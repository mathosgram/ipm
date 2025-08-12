# Configuration

Configure IPM in VS Code settings (`Ctrl+,` or `Cmd+,`).

## Example Complete Configuration

```json
{
  "ipm.languageModel.provider": "openai",
  "ipm.languageModel.model": "gpt-4o",
  "ipm.languageModel.apiKey": "sk-your-api-key-here",
  "ipm.languageModel.apiUrl": "https://api.openai.com/v1/",
  "ipm.languageModel.temperature": 0.7,
  "ipm.languageModel.maxTokens": 1500,
  "ipm.scrollPreviewWithEditor": true,
  "ipm.markEditorSelection": true,
  "ipm.trace": "off"
}
```

## Language Model Configuration

The following settings mainly control the language model used for IPM testing feature within VSCode.

### Language Model Provider

```json
{
  "ipm.languageModel.provider": "openai"
}
```

**Options:** `openai`, `microsoft`, `anthropic`, `google`  
**Default:** `openai`

### Model Name

```json
{
  "ipm.languageModel.model": "gpt-4o"
}
```
**Default:** `gpt-4o`  
For Azure OpenAI, use the deployment name. For other providers, use the model code name.

### Temperature

```json
{
  "ipm.languageModel.temperature": 0.5
}
```
**Default:** `0.5`  
**Range:** `0.0` to `2.0`  
Controls randomness in responses. Lower values are more deterministic.

### Max Tokens

```json
{
  "ipm.languageModel.maxTokens": 2000
}
```
**Default:** `0` (unlimited)  
Maximum number of completion tokens to generate.

### API Key

```json
{
  "ipm.languageModel.apiKey": "your-api-key-here"
}
```
**Required** for most providers. Keep this secure and never commit to version control.

### API URL

```json
{
  "ipm.languageModel.apiUrl": "https://api.openai.com/v1/"
}
```
**Examples:**
- OpenAI: `https://api.openai.com/v1/`
- Azure OpenAI: `https://westeurope.api.cognitive.microsoft.com/`
- Custom OpenAI-compatible: `https://api.example.com/v2/`

### API Version

```json
{
  "ipm.languageModel.apiVersion": "2024-02-15-preview"
}
```
**Optional** - Mainly used for OpenAI and Azure OpenAI services.

### Provider-Specific Examples

#### Azure OpenAI
```json
{
  "ipm.languageModel.provider": "microsoft",
  "ipm.languageModel.model": "my-gpt4-deployment",
  "ipm.languageModel.apiKey": "your-azure-api-key",
  "ipm.languageModel.apiUrl": "https://your-resource.openai.azure.com/",
  "ipm.languageModel.apiVersion": "2024-02-15-preview"
}
```

#### Anthropic Claude
```json
{
  "ipm.languageModel.provider": "anthropic",
  "ipm.languageModel.model": "claude-3-5-sonnet-20241022",
  "ipm.languageModel.apiKey": "your-anthropic-api-key"
}
```

#### Google Gemini
```json
{
  "ipm.languageModel.provider": "google",
  "ipm.languageModel.model": "gemini-1.5-pro",
  "ipm.languageModel.apiKey": "your-google-api-key"
}
```

## Preview & Editor Settings

> These features need further testing. Please report bugs if you need this feature but it does not work as expected.

### Scroll Synchronization

```json
{
  "ipm.scrollPreviewWithEditor": true,
  "ipm.scrollEditorWithPreview": true
}
```
**Default:** `true`  
Synchronize scrolling between editor and preview panes.

### Editor Selection

```json
{
  "ipm.markEditorSelection": true,
  "ipm.doubleClickToSwitchToEditor": true
}
```
**Default:** `true`  
Highlight current editor selection in preview and enable double-click navigation.

## Development Settings

### Debugging
```json
{
  "ipm.trace": "verbose"
}
```
**Options:** `off`, `verbose`  
**Default:** `off`

Enable detailed tracing for troubleshooting.

### Telemetry

```json
{
  "ipm.telemetry.connection": ""
}
```
**Default:** `""` (empty)  
Development setting for telemetry connection string.
