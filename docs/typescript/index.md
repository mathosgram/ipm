# TypeScript API Reference

This documentation is auto-generated from the TypeScript source code using TypeDoc.

## Installation

To use the IPM TypeScript API, install the package via npm:

```bash
npm install ipmjs
```

## Quick Start

```tsx
import { Paragraph, Image } from 'ipm/essentials';
import { read, write } from 'ipm';
const prompt = <Paragraph>
  Hello, world! Here is an image:
  <Image src="photo.jpg" alt="A beautiful scenery" />
</Paragraph>;

// Parse the prompt components into an intermediate representation (IR)
const ir = await read(prompt);

// Render it to different formats
const markdown = write(ir);
```

## Links

- [Components Documentation](../language/components.md): detailed component specifications with examples and parameters.
- [TypeScript API Reference](./reference/README.md): auto-generated API reference for TypeScript components and utilities.
