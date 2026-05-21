# Contributing to Nova AI Framework

Thanks for your interest in contributing! Here's how to get started.

## Code of Conduct

Be excellent to each other. We're building something cool — let's keep it that way.

## How to Contribute

### Reporting Issues

- Check existing issues before filing
- Include Nova version (`nova --version`)
- Include framework versions (`nova status`)
- Describe steps to reproduce

### Submitting Changes

1. Fork the repo
2. Create a branch: `git checkout -b feature/my-feature`
3. Make your changes
4. Test: `./bin/nova status`
5. Commit: `git commit -m "Add my feature"`
6. Push: `git push origin feature/my-feature`
7. Open a Pull Request

### Development Setup

```bash
git clone https://github.com/nova-ai-framework/nova.git
cd nova
./install.sh
```

### Style Guide

- **Bash scripts:** `shellcheck` clean, `set -euo pipefail`, descriptive variable names
- **Documentation:** Markdown, clear headers, code examples
- **Landing page:** Pure HTML/CSS/JS, no frameworks, responsive dark theme

## Pull Request Guidelines

- One feature per PR
- Include tests where applicable
- Update docs for any CLI or behavior changes
- Keep commits small and well-described

## Adding a New Framework

1. Add the framework to `bin/nova` — add to the `FRAMEWORKS` map and add a `cmd_route` case
2. Update `README.md` — add to the components table
3. Update `docs/CLI.md` — add routing example
4. Update `docs/architecture.md` — add to architecture diagram
5. Update `install.sh` — add framework check

## License

By contributing, you agree that your contributions will be licensed under Apache 2.0.