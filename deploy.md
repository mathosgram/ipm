# IPM Deployment Guide

## Prerequisites

Before deploying IPM, ensure you have:

1. **VS Code Extension Publishing**:
   - Install `vsce` (Visual Studio Code Extension Manager): `npm install -g vsce`
   - Get a Personal Access Token from Azure DevOps
   - Create a publisher account at [Visual Studio Code Marketplace](https://marketplace.visualstudio.com/manage)

2. **npm Publishing**:
   - npm account with publishing permissions
   - `npm` CLI installed and logged in

3. **Python Package Publishing**:
   - PyPI account with publishing permissions
   - `twine` installed: `pip install twine`

## VS Code Extension Deployment

### 1. Build the Extension
```bash
npm install
npm run build-extension
```

### 2. Package the Extension
```bash
vsce package
```

This creates a `.vsix` file that can be installed manually or published to the marketplace.

### 3. Publish to VS Code Marketplace
```bash
vsce publish
```

### 4. Manual Installation (Alternative)
Users can install the extension manually by:
1. Downloading the `.vsix` file from releases
2. Opening VS Code
3. Going to Extensions view (Ctrl+Shift+X)
4. Clicking "..." → "Install from VSIX..."
5. Selecting the downloaded `.vsix` file

## npm Package Deployment

### 1. Build the npm Package
```bash
npm run build-cli
```

### 2. Publish to npm
```bash
npm publish
```

## Python Package Deployment

### 1. Build the Python Package
```bash
cd python
python -m build
```

### 2. Publish to PyPI
```bash
twine upload dist/*
```

## GitHub Releases

1. Create a new release on GitHub
2. Tag the release with version (e.g., `v0.0.7`)
3. Upload the built `.vsix` file as a release asset
4. Include changelog and installation instructions

## Environment Variables

For automated deployment, set these environment variables:

- `VSCE_PAT` - Visual Studio Code Extension Personal Access Token
- `NPM_TOKEN` - npm publishing token
- `PYPI_TOKEN` - PyPI publishing token

## Automated CI/CD

The project includes Azure Pipelines configuration (`azure-pipelines.yml`) for automated building and testing. To enable automated publishing:

1. Add the environment variables to your CI/CD pipeline
2. Update the pipeline to include publishing steps
3. Configure branch protection rules for releases

## Version Management

Before deploying:
1. Update version in `package.json`
2. Update version in `pyproject.toml`
3. Update version in `packages/*/package.json` files
4. Create a git tag for the release
5. Update CHANGELOG.md with release notes

## Testing Deployment

### Local Testing
```bash
# Test VS Code extension locally
code --install-extension ipm-0.0.7.vsix

# Test npm package locally
npm install -g ./ipm-0.0.7.tgz

# Test Python package locally
pip install ./dist/ipm-0.0.7-py3-none-any.whl
```

### Smoke Testing
1. Install the extension in VS Code
2. Create a test `.ipm` file
3. Verify syntax highlighting works
4. Test preview functionality
5. Test prompt execution with configured LLM

## Rollback Process

If issues are found after deployment:

1. **VS Code Extension**: Unpublish the problematic version using `vsce unpublish`
2. **npm Package**: Deprecate the version using `npm deprecate`
3. **Python Package**: Yank the release on PyPI (cannot be deleted)
4. **GitHub**: Delete the problematic release tag

## Support and Maintenance

- Monitor extension ratings and reviews on VS Code Marketplace
- Respond to issues on GitHub
- Keep dependencies updated
- Test with latest VS Code versions
- Monitor download statistics and usage metrics