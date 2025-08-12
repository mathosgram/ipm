# VS Code IntelliSense Features

IPM comes with features that enhance your editing experience in Visual Studio Code, offering a more interactive way to work with your prompt files. Here’s how to make the most of these features:

### Diagnostics

![VSCode Diagnostics](../media/vscode-diagnosis.png)

The IPM extension provides real-time error detection and validation for your `.ipm` files through VS Code's diagnostics system. This helps you catch syntax errors, invalid attributes, and other issues as you write your prompts.

#### Types of Diagnostics

The IPM extension detects various types of issues:

- **Syntax Errors**: Invalid XML/IPM syntax, unclosed tags, malformed attributes
- **Component Validation**: Unknown components or incorrect component usage
- **Attribute Errors**: Invalid attributes for specific components or incorrect attribute values
- **File Reference Issues**: Problems with referenced context files, stylesheets, or other external resources
- **Expression Evaluation Errors**: Issues with template expressions and variable references

#### Real-time Validation and Working with Multiple Files

Diagnostics are updated automatically as you edit:

1. **On File Save**: Complete validation is triggered when you save the file
2. **Incremental Updates**: Basic syntax checking happens as you type
3. **Context-aware**: Validation considers your context files and stylesheets for more accurate error reporting

The diagnostics system can validate references across multiple files. It vlidates that referenced `.context.json` files exist and are properly formatted. It also checks `.stylesheet.json` files for syntax and structure issues.

### Hover Tooltips

When you hover over tags, attributes, or expression parts in your `.ipm` file, VSCode will display helpful tooltips.

- **Tags:** Hovering over a tag (e.g., `<p>`) will show you the documentation for that component (if available).
- **Attributes:** Hovering over an attribute (e.g., `speaker` in `<p speaker="human">`) will show you the documentation for that attribute, including its type and accepted values.
- **Errors:** Hovering over a problematic element, it will show you the error cause and reason, which will help you understand the issue and fix it.

To use it, simply open your `.ipm` file in VSCode and hover over any token.

### Side Preview

The side preview feature shows a live rendering of your prompt. As you make changes, you can see how your prompt structure and styles are applied.

Install the IPM VSCode extension, then open your `.ipm` file. Activate the side preview panel by:

1. **Click Show Preview Button:** Click the show preview button at the top-right corner of active editor, or type "IPM: Open IPM Preview" in the command palette and select the command.
2. **Side-by-side:** The preview will update automatically as you edit.

### Auto-completion

Autocompletion assists you by suggesting component tags, attribute names, and possible attribute values. This helps ensure your syntax is correct and speeds up development.

While editing a `.ipm` file in VSCode:

- **Tag Completion:** Start typing a tag name (e.g., `<p`). VSCode with the IPM extension will offer completions, such as `<p>`, `<paragraph>`, or other available components. It also suggests closing tags.
- **Attribute Completion:** Inside an opening tag, type a space or start typing an attribute name (e.g., `class`).  You'll see suggestions for valid attributes for that component (e.g., `className`).
- **Attribute Value Completion:**  For some attributes, IPM can suggest possible values. For example, if you type `<question speaker="`, you might see suggestions like `"human"` or `"ai"`.

This feature significantly improves the efficiency and accuracy of writing IPM code.

## Testing Prompts

![Testing Prompts](../media/vscode-test.png)

IPM provides integrated testing capabilities that allow you to test your prompts directly within VS Code against various language models. This feature helps you validate your prompts and see their output without leaving the editor.

### Testing with Chat Models

Use the **Test current prompt on Chat Models** command to test your `.ipm` file with chat-based language models. This sends your prompt to the configured language model and displays the response in VS Code's output panel.

### Testing with Text Completion Models  

For non-chat models, use the **Test current prompt on Text Completion Models** command. This is useful for testing prompts designed for text completion rather than conversational AI models.

### Rerunning Tests

The **Clear output and rerun last test** command allows you to quickly clear the previous output and rerun your last test, making it easy to iterate on your prompts.

### Aborting Tests

If a test is taking too long or you need to stop it, use the **Abort current prompt test** command to cancel the ongoing request.

Before testing prompts, make sure you have configured your [language model settings](./configuration.md):
- Set your model provider (OpenAI, Azure OpenAI, Anthropic, or Google GenAI)
- Configure your API key and endpoint URL
- Choose your preferred model name

## Prompt Gallery

The Prompt Gallery provides access to pre-built prompt templates and allows you to manage your own custom prompts. Access it from the IPM activity bar in VS Code.

### Built-in Templates

The gallery includes several built-in prompt templates covering common use cases:
- **Ask**: General question-answering prompts
- **Chat**: Conversational prompts
- **Edit**: Text editing and revision prompts

Gallery prompts can be used with the IPM chat participant by typing `@ipm /<prompt-name>` in any VS Code chat interface, where `<prompt-name>` is the name of your gallery prompt.

### Managing Custom Prompts

You can add your own prompts to the gallery:

1. **Add Prompt**: Click the plus (+) icon in the gallery view to add a new prompt template
2. **Edit Prompt**: Use the pencil icon to modify existing user-created prompts
3. **Delete Prompt**: Remove prompts you no longer need with the trash icon

The usage of custom prompts are the same as built-in prompts. You can use them in the IPM chat participant or test them directly.

## List of Available Commands

| Command | Description |
|---------|-------------|
| `ipm.test` | Test current prompt on Chat Models |
| `ipm.testNonChat` | Test current prompt on Text Completion Models |
| `ipm.testRerun` | Clear output and rerun last test |
| `ipm.testAbort` | Abort current prompt test |
| `ipm.showPreview` | Open IPM Preview |
| `ipm.showPreviewToSide` | Open IPM Preview to the Side |
| `ipm.showLockedPreviewToSide` | Open Locked IPM Preview |
| `ipm.showSource` | Show Source File |
| `ipm.addContextFile` | Add Context File |
| `ipm.addStylesheetFile` | Add Stylesheet File |
| `ipm.removeContextFile` | Remove Context File |
| `ipm.removeStylesheetFile` | Remove Stylesheet File |
| `ipm.gallery.addPrompt` | Add Prompt to Gallery |
| `ipm.gallery.deletePrompt` | Delete Prompt from Gallery |
| `ipm.gallery.editPrompt` | Edit Prompt in Gallery |
| `ipm.telemetry.completion` | Telemetry: Completion |