# Learning Typst because I want to make better reports for uni

Because I learn best when I do small projects, I want to become proficient in Typst by building things step by step. This is also a good excuse to finally learn Conway's Game of Life (I have a 2-hour video in my watch later playlist from two years ago, and funnily enough, the first search result for “advanced projects in Typst” is actually Conway's Game of Life). I’ll watch that video after I do everything by myself [add link] muahaha.

## Setup

### Installation

```bash
brew install typst
```

_Alternative: Use the web version at typst.app_

### First Steps

Created a file with the `.typ` extension and wrote my first Typst document:

```typst
= Hello Typst
```

_Note: The `=` is equivalent to `#` in Markdown for headings_

Compiled it using:

```bash
typst compile hello.typ
```

The PDF generated inside VS Code, but it showed as gibberish initially. Solution: installed the `vscode-pdf` extension to properly visualize PDFs in VS Code.

## Basic Syntax

### Code Insertion

Use `#` to insert code (variables, expressions, function calls)

- Important: No spaces between `#` and the expressions

### Variables

Define variables with `let`:

```typst
#let name = "value"
```

Example: Create 2 variables and display their sum

```typst
#let a = 5
#let b = 3
#(a + b)
```

### Functions

Functions are defined using `let` with a syntax similar to JavaScript arrow functions or function expressions:

```typst
#let add(a, b) = a + b
```

### Conditionals

Use curly braces `{...}` for conditional logic:

```typst
#let describe(number) = {
  if (number > 0) {
    "positive"
  }
  else if (number == 0) {
    "zero"
  }
  else {
    "negative"
  }
}
```

### Modulo Operations

BRUHHH, Took me 10 minutes to figure this out. To compute modulo (for example, checking if a number is odd or even), you can't use the intuitive `n % 2` or `n mod 2`. Instead, you must use:

```typst
#calc.rem(n, 2)
```

Where `calc.rem()` is the remainder function from the `calc` library. Not intuitive at all. Okay, because of this, I'm going to skim the docs to get a bird's eye first.

Okay, but because I also want to know how to format reports for uni:

_Italic_ → use underscores

- Numbered lists → start each item with `+`

* Bullet lists → start each item with `-`

Most common formatting elements have their own markup,
but for everything else you use **functions**.

For example, to add an image:

#image("path.jpg")

If you want a caption, combine the image with a figure:

#figure(
image("path.jpg"),
caption: [
_Write your amazing caption here._
]
) <amazing-image>

To reference this figure in the text, use a **label** (`<>`)
and refer to it with `@`.

Example: “As shown in @amazing-image, ...”

Math expressions go inside `$ ... $`, for example:
$ hello N*i sum*(i=0)^(N_i) $
