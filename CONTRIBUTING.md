# Contributing to Master Guide to Cybersecurity

## How to Contribute

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/my-contribution`)
3. Make your changes
4. Commit with a clear message
5. Push to your fork
6. Open a Pull Request

## Guidelines

- Only include **publicly available** cybersecurity resources
- Attribute sources where known
- Do not include copyrighted paywalled books, pirated material, or non-public vulnerability details
- Follow the existing directory structure under `books/<domain>/`
- Run `./loop/compile-master.sh` to regenerate the compiled guide after changes

## Adding New Book Sources

1. Add source entries to `books/<domain>/sources.md`
2. Run `./loop/compile-master.sh` to rebuild
3. Commit and push

## Code of Conduct

Be respectful and constructive. This is an educational and defensive security project.
