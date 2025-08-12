# Quick Start

Here's a very simple IPM example. Please put it in a file named `example.ipm`. Make sure it resides in the same directory as the `photosynthesis_diagram.png` image file.

```xml
<ipm>
  <role>You are a patient teacher explaining concepts to a 10-year-old.</role>
  <task>Explain the concept of photosynthesis using the provided image as a reference.</task>

  <img src="photosynthesis_diagram.png" alt="Diagram of photosynthesis" />

  <output-format>
    Keep the explanation simple, engaging, and under 100 words.
    Start with "Hey there, future scientist!".
  </output-format>
</ipm>
```

This example defines a role and task for the LLM, includes an image for context, and specifies the desired output format. With the IPM toolkit, the prompt can be easily rendered with a flexible format, and tested with a vision LLM.

## YouTube Video

We also recommend watching our [YouTube video](https://youtu.be/b9WDcFsKixo) for a quick introduction to IPM and how to get started.

## Next Steps

- [Learn IPM Syntax](./standalone.md): Understand the structure and syntax of IPM files.
- [Explore Components](./components.md): Discover the available components and how to use them.
- [Install VS Code Extension](../vscode/index.md): Set up the IPM extension for Visual Studio Code to enhance your development experience.
- [Configure Python SDK](../python/index.md): Learn how to configure the IPM Python SDK for your projects and integrate into your workflow.
