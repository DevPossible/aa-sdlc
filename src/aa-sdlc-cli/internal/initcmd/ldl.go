package initcmd

import (
	"bytes"
	"crypto/sha256"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"regexp"
	"strings"

	"aasdlc.com/aa/internal/config"
	"aasdlc.com/aa/internal/content"
)

func ldlTools() []config.Tool {
	return []config.Tool{
		{Name: "PowerShell", Category: "shell", Version: "7.4", Check: "pwsh --version"},
		{Name: "LDL", Category: "requirements", Version: "0.10.0", Check: "ldl version", Docs: "https://ldlspec.com/cli"},
		{Name: "powershell-yaml", Category: "requirements", Check: "pwsh -NoProfile -Command \"Import-Module powershell-yaml -ErrorAction Stop\"", Docs: "https://www.powershellgallery.com/packages/powershell-yaml"},
	}
}

func projectFolders(c *config.Config) map[string]string {
	f := config.Defaults().Folders
	for k, v := range c.Folders {
		f[k] = v
	}
	if _, ok := f["ldl"]; !ok {
		f["ldl"] = "ldl"
	}
	if _, ok := f["reviews"]; !ok {
		f["reviews"] = "docs/knowledge/Requirements"
	}
	return f
}

// Refuse ambiguous output ownership and paths through symlinks before creating files.
func validateLayout(dir string, f map[string]string) error {
	var roots []string
	valid := regexp.MustCompile(`^[a-zA-Z0-9_./ -]+$`)
	for _, k := range []string{"ldl", "features", "reviews", "scripts", "documents", "source", "tests", "decisions", "knowledge"} {
		p := f[k]
		p = filepath.ToSlash(p)
		if !filepath.IsLocal(p) || !valid.MatchString(p) || filepath.ToSlash(filepath.Clean(p)) != p {
			return fmt.Errorf("invalid project folder %s: %q", k, p)
		}
		path := dir
		for _, part := range strings.Split(p, "/") {
			if strings.TrimRight(part, " .") != part || strings.EqualFold(part, ".git") {
				return fmt.Errorf("unsafe project folder %q", p)
			}
			path = filepath.Join(path, part)
			info, err := os.Lstat(path)
			if (err == nil && !info.IsDir()) || (err != nil && !os.IsNotExist(err)) {
				return fmt.Errorf("unsafe folder or link %s", path)
			}
		}
		if k == "documents" || k == "knowledge" {
			continue
		}
		root := strings.ToLower(p) + "/"
		for _, other := range roots {
			if strings.HasPrefix(root, other) || strings.HasPrefix(other, root) {
				return fmt.Errorf("overlapping project folders %s and %s", other, root)
			}
		}
		roots = append(roots, root)
	}
	return nil
}

const requirementsWorkspace = `{
  specVersion = "1.0",
  format = "ldl-workspace-draft/1",
  folder = "requirements",
  recursive = true,
  include = ["*.requirements.ldl", "*.requirements.ton", "*.requirements.ldl.ton"]
}
`
const reviewWorkspace = `{
  specVersion = "1.0",
  format = "ldl-workspace-draft/1",
  folder = ".",
  recursive = true,
  include = ["*.requirements.ldl", "*.requirements.ton", "*.requirements.ldl.ton", "*.governance.ldl", "*.governance.ton", "*.governance.ldl.ton"]
}
`

// A second pair could silently switch an existing project to an empty scope.
func existingWorkspaces(root *os.Root, source string) (bool, error) {
	found := false
	for _, ext := range []string{".ldl", ".ton", ".ldl.ton"} {
		count := 0
		for _, stem := range []string{"requirements.workspace", "review.workspace"} {
			path := filepath.Join(source, stem+ext)
			info, err := root.Lstat(path)
			if os.IsNotExist(err) {
				continue
			}
			if err != nil {
				return false, err
			}
			if !info.Mode().IsRegular() {
				return false, fmt.Errorf("expected a regular workspace file at %s", path)
			}
			count++
		}
		if count == 1 || (count == 2 && found) {
			return false, fmt.Errorf("expected one matching requirements and review workspace pair in %s", source)
		}
		found = found || count == 2
	}
	return found, nil
}

func seedFile(root *os.Root, name, body string) error {
	if err := root.MkdirAll(filepath.Dir(name), 0755); err != nil {
		return err
	}
	file, err := root.OpenFile(name, os.O_WRONLY|os.O_CREATE|os.O_EXCL, 0644)
	if os.IsExist(err) {
		return nil
	}
	if err != nil {
		return err
	}
	_, err = file.WriteString(body)
	if closeErr := file.Close(); err == nil {
		err = closeErr
	}
	return err
}

func deployLDLScript(root *os.Root, script string) error {
	files, err := content.Scripts()
	if err != nil {
		return err
	}
	data := files["Sync-Ldl.ps1"]
	if len(data) == 0 {
		return fmt.Errorf("missing LDL helper in package")
	}
	stamp := script + ".sha256"
	hash, err := root.ReadFile(stamp)
	if err != nil && !os.IsNotExist(err) {
		return err
	}
	old, err := root.ReadFile(script)
	if err == nil && !bytes.Equal(old, data) && strings.TrimSpace(string(hash)) != fmt.Sprintf("%x", sha256.Sum256(old)) {
		return fmt.Errorf("preserving locally modified %s. Compare with the package before updating", script)
	}
	if err != nil && !os.IsNotExist(err) {
		return err
	}
	if err := root.MkdirAll(filepath.Dir(script), 0755); err != nil {
		return err
	}
	if !bytes.Equal(old, data) {
		if err := root.WriteFile(script, data, 0644); err != nil {
			return err
		}
	}
	return root.WriteFile(stamp, []byte(fmt.Sprintf("%x\n", sha256.Sum256(data))), 0644)
}

// InstallLDL refreshes managed tooling only. Workspace sources belong to the project.
func InstallLDL(dir string, c *config.Config, init bool, out io.Writer) error {
	f := projectFolders(c)
	if err := validateLayout(dir, f); err != nil {
		return err
	}
	root, err := os.OpenRoot(dir)
	if err != nil {
		return err
	}
	defer root.Close()
	existing, err := existingWorkspaces(root, f["ldl"])
	if err != nil {
		return err
	}
	script := filepath.ToSlash(filepath.Join(f["scripts"], ScriptsFolder, "Sync-Ldl.ps1"))
	if !init {
		if _, err := root.Stat(script + ".sha256"); os.IsNotExist(err) {
			fmt.Fprintln(out, "  no managed LDL helper. Kept project tooling unchanged. Use aa init to install the standard helper")
			return nil
		}
	}
	if err := deployLDLScript(root, script); err != nil {
		return err
	}
	fmt.Fprintf(out, "  LDL 0.10.0, PowerShell 7.4 and powershell-yaml required. From project root run pwsh -File \"%s\" -Check in CI.\n", script)
	if !init {
		return nil
	}
	if err := seedFile(root, filepath.Join(f["features"], ".gitattributes"), "*.feature text eol=lf\nldl-gherkin.json text eol=lf\n"); err != nil {
		return err
	}
	if err := seedFile(root, filepath.Join(filepath.Dir(script), ".gitattributes"), "Sync-Ldl.ps1 text eol=lf\n"); err != nil {
		return err
	}
	seeds := map[string]string{
		"requirements/.gitkeep": "",
		".gitattributes":        "*.ldl text eol=lf\n*.ton text eol=lf\n",
	}
	if !existing {
		seeds["requirements.workspace.ldl"] = requirementsWorkspace
		seeds["review.workspace.ldl"] = reviewWorkspace
		seeds["README.md"] = "Author *.requirements.ldl under requirements/ using LDL 0.10.0 and TON syntax. Start in Draft. Review the exact digest before approval. Use review.workspace.ldl for MCP and links. Never edit generated Markdown or Gherkin.\n\nRun from the repository root with PowerShell 7.4 and powershell-yaml installed.\n\n    pwsh -File \"" + script + "\"\n    pwsh -File \"" + script + "\" -Check\n"
	}
	for name, body := range seeds {
		if err := seedFile(root, filepath.Join(f["ldl"], name), body); err != nil {
			return err
		}
	}
	hook := filepath.Join(".git", "hooks", "pre-commit")
	command := "pwsh -NoProfile -NonInteractive -File \"" + script + "\" -Check -Staged"
	desired := "#!/bin/sh\n# aa-sdlc: check staged LDL\nexec " + command + "\n"
	old, err := root.ReadFile(hook)
	if string(old) == desired {
		return nil
	}
	if isDir(filepath.Join(dir, ".git", "hooks")) && (os.IsNotExist(err) || string(old) == preCommitHook(filepath.ToSlash(filepath.Dir(script)), filepath.ToSlash(f["features"]))) {
		return root.WriteFile(hook, []byte(desired), 0755)
	}
	fmt.Fprintf(out, "  hook left untouched. Add this check to the active pre-commit hook: %s\n", command)
	return nil
}
