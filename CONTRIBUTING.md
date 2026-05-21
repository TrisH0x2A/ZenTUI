# Contributing to Zentui

First of all, thank you for your interest in contributing to Zentui! Building a beautiful and capable TUI library takes community effort.

## How to Contribute

1. **Fork the Repository**: Make your changes in a personal fork.
2. **Component Structure**:
   - Every component should be its own `.zc` file inside `components/`.
   - Ensure the component exposes a robust API struct and `new()` initialization function.
   - Implement a `view(self) -> String` method for rendering.
3. **Coding Standards**:
   - We prefer explicitly named parameters.
   - For unused parameters required by interfaces (like `key`), prefix them with an underscore (e.g. `_key`).
   - Try to use `snprintf` safely inside `raw {}` blocks to prevent buffer overflows when building the string output.
   - Use Truecolor `\033[38;2;R;G;Bm` for all custom coloring to maintain the premium feel.
4. **Testing**:
   - Write a short demo or append to an existing demo inside `examples/`.
   - Run `make clean && make` to verify your code compiles warning-free.

## Creating a Pull Request
- Give your PR a descriptive title.
- Show screenshots of your new component rendering in the terminal! Visuals matter heavily in Zentui.
