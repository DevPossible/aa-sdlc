package initcmd

import (
	"bytes"
	"io"
	"os"
	"path/filepath"
	"strings"
	"testing"

	"aasdlc.com/aa/internal/config"
)

func TestLDLProjectLifecycle(t *testing.T) {
	dir := t.TempDir()
	runInit(t, dir, func(o *Options) { o.Requirements = "ldl" })
	read := func(name string) string {
		t.Helper()
		b, err := os.ReadFile(filepath.Join(dir, name))
		if err != nil {
			t.Fatal(err)
		}
		return string(b)
	}
	c, err := config.Load(filepath.Join(dir, config.FileName))
	if err != nil || c.Requirements != "ldl" || len(c.Tools) < 2 {
		t.Fatalf("missing LDL config: %v %v", c, err)
	}
	for name, term := range map[string]string{
		"ldl/review.workspace.ton": "governance", "ldl/requirements.workspace.ton": "requirements", "ldl/requirements/.gitkeep": "",
		"features/.gitattributes": "eol=lf", "scripts/aa-sdlc/Sync-Ldl.ps1": "--strict", "build.ps1": "Sync-Ldl.ps1 -Check",
		".git/hooks/pre-commit": "-Check -Staged", "CLAUDE.md": "edit LDL",
	} {
		if !strings.Contains(read(name), term) {
			t.Errorf("%s missing %q", name, term)
		}
	}
	if _, err := os.Stat(filepath.Join(dir, "scripts/aa-sdlc/Sync-FeatureFiles.ps1")); !os.IsNotExist(err) {
		t.Error("page scripts in LDL project")
	}
	write := func(name string) {
		if err := os.WriteFile(filepath.Join(dir, name), []byte("local"), 0644); err != nil {
			t.Fatal(err)
		}
	}
	write("ldl/review.workspace.ton")
	write(".git/hooks/pre-commit")
	if !strings.Contains(runInit(t, dir, nil), "hook left untouched") || read("ldl/review.workspace.ton") != "local" || read(".git/hooks/pre-commit") != "local" {
		t.Fatal("project edits lost")
	}
	if err := InstallLDL(dir, c, false, io.Discard); err != nil {
		t.Fatal(err)
	}
	write("scripts/aa-sdlc/Sync-Ldl.ps1")
	if err := InstallLDL(dir, c, false, io.Discard); err == nil || read("scripts/aa-sdlc/Sync-Ldl.ps1") != "local" {
		t.Fatal("modified helper overwritten")
	}
}

func TestLDLLayoutAndMode(t *testing.T) {
	dir := t.TempDir()
	for _, v := range []string{"", ".", "../elsewhere", ".git/hooks", "ldl", "Features/sub", "a//b", "bad$var"} {
		f := projectFolders(&config.Config{Folders: map[string]string{"reviews": v}})
		if err := validateLayout(dir, f); err == nil {
			t.Errorf("accepted %q", v)
		}
	}
	if err := validateLayout(dir, projectFolders(&config.Config{Folders: map[string]string{"ldl": "specs here", "reviews": "published"}})); err != nil {
		t.Fatal(err)
	}
	runInit(t, dir, nil)
	for _, v := range []string{"ldl", "typo"} {
		err := Run(Options{Path: dir, Requirements: v, UserConfigPath: filepath.Join(dir, "user.yaml")}, &bytes.Buffer{}, io.Discard)
		if err == nil {
			t.Errorf("accepted %q", v)
		}
	}
}
