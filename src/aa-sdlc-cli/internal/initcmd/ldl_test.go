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
		"ldl/review.workspace.ldl": "*.governance.ldl", "ldl/requirements.workspace.ldl": "*.requirements.ldl", "ldl/requirements/.gitkeep": "",
		"ldl/.gitattributes": "*.ldl text eol=lf", "ldl/README.md": "0.10.0",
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
	write("ldl/review.workspace.ldl")
	write(".git/hooks/pre-commit")
	if !strings.Contains(runInit(t, dir, nil), "hook left untouched") || read("ldl/review.workspace.ldl") != "local" || read(".git/hooks/pre-commit") != "local" {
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

func TestLDLWorkspaceUpgrade(t *testing.T) {
	for _, ext := range []string{".ton", ".ldl.ton"} {
		t.Run(ext, func(t *testing.T) {
			dir := t.TempDir()
			source := filepath.Join(dir, "ldl")
			if err := os.Mkdir(source, 0755); err != nil {
				t.Fatal(err)
			}
			seed := func(name string) {
				t.Helper()
				if err := os.WriteFile(filepath.Join(source, name), []byte("local"), 0644); err != nil {
					t.Fatal(err)
				}
			}
			cfg := config.Defaults()
			seed("requirements.workspace" + ext)
			if err := InstallLDL(dir, &cfg, true, io.Discard); err == nil {
				t.Fatal("accepted incomplete pair")
			}
			seed("review.workspace" + ext)
			runInit(t, dir, func(o *Options) { o.Requirements = "ldl" })
			for _, stem := range []string{"requirements.workspace", "review.workspace"} {
				if data, err := os.ReadFile(filepath.Join(source, stem+ext)); err != nil || string(data) != "local" {
					t.Fatalf("lost legacy workspace %s: %v", stem, err)
				}
				if _, err := os.Stat(filepath.Join(source, stem+".ldl")); !os.IsNotExist(err) {
					t.Fatal("created parallel workspace")
				}
				seed(stem + ".ldl")
			}
			if err := InstallLDL(dir, &cfg, false, io.Discard); err == nil {
				t.Fatal("accepted competing pairs")
			}
		})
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
