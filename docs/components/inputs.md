# Form Inputs

Zentui handles interactive inputs beautifully, allowing full keyboard control.

## `TextInput`
A single-line text field that handles typing, backspace, and cursor movement.

```zenc
let text_input = TextInput::new(30, "Placeholder...");
text_input.handle_key(key); // Call this inside your update loop
```

## `PasswordInput`
Behaves identically to `TextInput` but masks all typed characters with `*`.

## `Toggle`
A boolean switch `[ ON ]` or `[ OFF ]`.

## `Checkbox`
A classic `[x]` vs `[ ]` selection box.

## `Select`
A dropdown menu alternative that lets you cycle through an array of strings.
