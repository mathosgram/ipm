# IPM Visual Code Extension

The IPM Visual Studio Code extension provides comprehensive support for working with IPM files.

## Features

- **Syntax Highlighting**: Full syntax highlighting for `.ipm` files
- **IntelliSense**: Auto-completion and suggestions
- **Preview Panel**: Live preview of IPM rendering
- **Model Testing**: Test prompts directly in VS Code
- **Gallery**: Built-in prompt gallery for common patterns

## Installation

Install from [Visual Studio Code Marketplace](https://marketplace.visualstudio.com/items?itemName=ipm-team.ipm).

You can also install the extension manually by downloading the `.vsix` file from our [GitHub releases page](https://github.com/microsoft/ipm/releases) and installing it in VS Code via the Extensions view.

Before testing prompts with the IPM toolkit, make sure you have configured your preferred LLM model, API key, and endpoint. If these are not set, prompt testing will not work.

**To configure in Visual Studio Code:**
- Open the extension settings (open "Settings" and search for "IPM").
- Set your model provider (e.g., OpenAI, Azure, Google), API key, and endpoint URL in the IPM section.
- Alternatively, you can add these settings directly to your `settings.json` file.
