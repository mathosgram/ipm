# IPM Standalone File Mode

## Introduction to Standalone File Mode

IPM (Prompting Markup Language) provides a convenient way to create prompts using a markup language that is easy to read and write. The standalone file mode is the most commonly used approach, where you create a file with a `.ipm` extension. This file contains XML-like syntax that IPM renders into a prompt. This mode is particularly useful for creating reusable templates and managing complex prompts without embedding IPM directly in JSX files or using a Python SDK.

In this mode, you wrap your content with a top-level `<ipm>` tag, allowing IPM to parse and render your markup correctly. Below is a guide on how to effectively use the standalone file mode.

## Basic Usage

To create a IPM file, simply create a file with the `.ipm` extension and wrap your content within the `<ipm>` tag:

```xml
<ipm>
  <p>Hello, world!</p>
</ipm>
```

You can also type anything without a `ipm` tag, and it will be treated as a string. It's called "free text mode" in IPM. However, it has several limitations currently, including unabling to render any XML tags wrapped with `<>`, unabling to use many special characters, and unabling to use all the wonderful features of IPM. So, it's always recommended to use the `ipm` tag before everything.

**Tip: Glossary for Beginners:**

- **Tag:** A tag is a fundamental building block in XML (and IPM). It's used to mark the beginning and end of an element. Tags are enclosed in angle brackets (`<` and `>`). For example, `<p>` is an opening tag, and `</p>` is a closing tag. Everything between the opening and closing tags is considered part of that element.
- **Attribute:** An attribute provides additional information about an element. Attributes are placed inside the opening tag, and they consist of a name and a value (enclosed in double quotes). For example, in `<p speaker="human">`, `speaker` is the attribute name, and `"human"` is the attribute value.
- **Content:** The content is the text or other elements that appear between the opening and closing tags of an element. For example, in `<p>Hello, world!</p>`, "Hello, world!" is the content of the `<p>` element.

**Escape Characters:** In IPM, you can use escape characters to include special characters in your content and attribute values. Due to an implementation issue, the escape syntax in IPM is slightly different from what you would know in HTML or XML. For example, to include a double quote (`"`) in your content, you can use `#quot;` (rather than `&quot;`). Here are some common escape characters:

1. `#quot;` for `"`
2. `#apos;` for `'`
3. `#amp;` for `&`
4. `#lt;` for `<`
5. `#gt;` for `>`
6. `#hash;` for `#`
7. `#lbrace;` for `{`
8. `#rbrace;` for `}`

It's not necessary to use the escape characters for most cases, but they can be helpful when you are having trouble displaying those characters in certain cases.

## Template Engine

The template engine of IPM allows you to incorporate dynamic content and control structures. Here are some key features.

### Expressions

You can use expressions enclosed in double curly brackets (`{{` `}}`) to evaluate variables or expressions dynamically:

```xml
<ipm>
  <p>Hello, {{name}}!</p>
</ipm>
```

In this example, if `name` is set to "Alice" (e.g., using a `<let>` tag, described below), the output will be "Hello, Alice!".

#### Usage in Attributes

Expressions can also be used within attribute values:

```xml
<ipm>
  <task caption="Task #{{index}}">This is task No. {{index}}.</p>
</ipm>
```

This renders to the following when `index` is set to 1.

```
# Task #1

This is task No. 1.
```

#### Expression Usages

IPM supports various JavaScript expressions within the double curly brackets. This includes but is not limited to:

- **Variables:**  `{{variableName}}`
- **Arithmetic:** `{{a + b}}`, `{{x * y}}`, `{{count / total}}`
- **String Concatenation:** `{{firstName + " " + lastName}}`
- **Array Access:** `{{myArray[0]}}`
- **Object Property Access:** `{{myObject.propertyName}}`
- **Function Calls:** `{{myFunction(arg1, arg2)}}` (if `myFunction` is defined in the context)
- **Ternary Operators:** `{{condition ? valueIfTrue : valueIfFalse}}`
- **Accessing loop variables:** `{{loop.index}}` (explained in the "For Attribute" section)

### Let Expressions

The `<let>` tag allows you to define variables, import data from external files, and set values within your IPM template.

#### Syntax 1: Setting a variable from a value

```xml
<ipm>
  <let name="greeting" value="Hello, world!" />
  <p>{{greeting}}</p>
</ipm>
```

This will output "Hello, world!".  The `value` attribute can contain a string, number, or a IPM expression.

#### Syntax 2: Importing data from a file

```xml
<ipm>
  <let name="users" src="users.json" />
  <p>First user: {{users[0].name}}</p>
</ipm>
```

This imports the contents of `users.json` and assigns it to the `users` variable.  The `src` attribute specifies the path to the file (relative to the IPM file). The optional `type` attribute can specify the file type (e.g., "json", "text", "csv"). If not provided, IPM attempts to infer it from the file extension.

#### Syntax 3: Importing data from a file without a name

```xml
<ipm>
  <let src="config.json" />
  <p>API Key: {{apiKey}}</p>
</ipm>
```
If `config.json` contains `{ "apiKey": "your_api_key" }`, this will output "API Key: your_api_key". When you use `src` without `name`, and the file content is a JSON object, the properties of that object are directly added to the context.

#### Syntax 4: Setting a variable using inline JSON

```xml
<ipm>
  <let name="person">
    {
      "name": "Alice",
      "age": 30
    }
  </let>
  <p>Name: {{person.name}}, Age: {{person.age}}</p>
</ipm>
```

This defines a `person` variable with the given JSON object. You can also specify the `type` attribute:

```xml
<ipm>
  <let name="count" type="integer">5</let>
  <p>Count: {{count}}</p>
</ipm>
```

#### Syntax 5: Setting a variable from an expression

```xml
<ipm>
  <let name="base" value="10" />
  <let name="increment" value="5" />
  <let name="total" value="{{ base + increment }}" />
  <p>Total: {{ total }}</p>  <!-- Output: Total: 15 -->
</ipm>
```

### Type-Autocasting in Attributes

The attributes of components will be automatically cast based on their defined types in the component documentation. This means you don't have to worry about manually converting types in many cases.

- **Boolean:** If an attribute is defined as a boolean, values like `"true"`, `1`, `"1"`, or `{{true}}` will be cast to the boolean value `true`. Similarly, `"false"`, `0`, `"0"`, or `{{false}}` will be cast to `false`.
- **Number:** If an attribute is defined as a number, values like `"123"`, `45.6`, `{{anyNumber}}` or `{{myNumber+1.3}}` will be cast to their corresponding numeric values.
- **Object:** If an attribute is defined as an object, IPM will attempt to parse the attribute value as a JSON string. For example, `data="{{{name: 'John', age: 30}}}"` or `data='{"name":"John","age":30}'` will be parsed into the corresponding JavaScript object.
* **String:** If an attribute is a string, no casting is performed.

In the following example, the first auto-casting happened at let, where `true` is converted to boolean at `let` expression.

```xml
<ipm>
  <let name="boolVar" type="boolean" value="true"/>
  <let name="numVar" type="number" value="42"/>
  <let name="objVar" type="object" value="{{ { key: 'value' } }}"/>

  <MyComponent boolProp="{{boolVar}}" numProp="{{numVar}}" objProp="{{objVar}}" stringProp="hello"/>
</ipm>
```

If MyComponent is defined with `boolProp` as boolean, `numProp` as number, `objProp` as object, and `stringProp` as string, the values will be interpreted and auto-casted again when `MyComponent` is used.

### For Attribute

To loop over a list, use the `for` attribute. The syntax is `for="itemName in listName"`.

```xml
<ipm>
  <list>
    <item for="item in ['apple', 'banana', 'cherry']">{{item}}</item>
  </list>
</ipm>
```

This will render a list with "apple", "banana", and "cherry".

#### Loop Variables

Inside the loop, you have access to special `loop` variables:

- `loop.index`: The current iteration index (starting from 0).
- `loop.length`: The total number of items in the list.
- `loop.first`: `true` if it's the first iteration, `false` otherwise.
- `loop.last`: `true` if it's the last iteration, `false` otherwise.

Example:

```xml
<ipm>
<let name="all_demos" value='[
    { "input": "What is your name?", "output": "My name is IPM." },
    { "input": "What can you do?", "output": "I can generate prompts." }
]'/>
  <examples>
    <example for="example in all_demos" chat="false" caption="Example {{ loop.index + 1 }}" captionStyle="header">
      <input>{{ example.input }}</input>
      <output>{{ example.output }}</output>
    </example>
  </examples>
</ipm>
```

This will generate two examples, with captions "Example 1" and "Example 2", displaying the input and output from each demo in the `all_demos` array. Note that we use `loop.index + 1` because `loop.index` starts from 0.

### If Condition

You can conditionally render elements using the `if` attribute:

```xml
<ipm>
  <let name="isVisible" value="true"/>
  <let name="isHidden" value="{{ !isVisible }}"/>
  <p if="isVisible">This paragraph is visible.</p>
  <p if="isHidden">This paragraph is hidden.</p>
</ipm>
```

If `isVisible` is `true`, the first paragraph will be rendered. The second paragraph will not be rendered because isHidden is false. The value of `if` can be a simple variable name (which is treated as a boolean) or a IPM expression.

### Include Files

You can split prompts into multiple files and include them using the `<include>` tag.

```xml
<ipm>
  <include src="snippet.ipm" />
</ipm>
```

The file specified in `src` is read and its contents are injected as if they were written in place. Variables from the current context are available inside the included file. The `for` and `if` attributes work as expected:

```xml
<ipm>
  <include src="row.ipm" for="i in [1,2,3]" />
  <include src="footer.ipm" if="showFooter" />
</ipm>
```

## Stylesheet

IPM allows you to define styles for your elements using the `<stylesheet>` tag.  This enables you to apply CSS-like styles (or, more generally, component attributes) to your markup.

### Using Stylesheet

You can define styles within a `<stylesheet>` tag. The stylesheet must be a valid JSON object and must be placed directly under the root `<ipm>` element.

```xml
<ipm>
  <stylesheet>
    {
      "p": {
        "syntax": "json"
      }
    }
  </stylesheet>
  <p>This text will be rendered as JSON.</p>
</ipm>
```

In this example, all `<p>` elements will have their `syntax` attribute set to `"json"`. You can set any attribute of a component using the stylesheet.

### ClassName Attribute

Elements can be identified with a `className` attribute for styling.  The stylesheet can then target elements with specific class names using a CSS-like selector syntax (using a dot `.` before the class name).

```xml
<ipm>
  <table className="csv" records="[[1,2,3],[4,5,6]]"/>
  <stylesheet>
    {
      ".csv": {
        "syntax": "csv",
        "writerOptions": "{\\"csvSeparator\\": \\";\\", \\"csvHeader\\": false}"
      }
    }
  </stylesheet>
</ipm>
```

Here, the `<table>` element has the class name "csv".  The stylesheet targets elements with the class "csv" (using `.csv`) and sets their `syntax` to "csv" and `writerOptions` to a specific JSON string. Note the escaped backslashes (`\\`) in the `writerOptions` value, which are necessary because the stylesheet itself is a JSON string.  This example will render to:

```
1;2;3
4;5;6
```

**NOTE:** *The writerOptions API is experimental and is subject to change.*
