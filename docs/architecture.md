# Architecture

Zentui relies heavily on a hybrid of Zen C struct abstraction and raw C performance.

## The `raw {}` Block

To achieve the maximum possible performance when formatting ANSI escape codes, Zentui bypasses Zen C's high-level string concatenation for the inner rendering loops.

Instead, components pre-allocate a large `char` buffer on the stack and use `raw {}` blocks to drop directly into C and use `snprintf` to blast characters into the buffer.

```zenc
fn view(self) -> String {
    let buf: char[4096];
    raw {
        int p = 0;
        p += snprintf(buf + p, sizeof(buf) - p, "\033[38;2;...m");
    }
    return String::new((char*)buf);
}
```

This ensures zero memory allocations during a render tick, making it fast enough for 60FPS UI rendering!

## State Management

Each demo relies on a master `Model` struct. 
You mutate the `Model` in the `update()` loop based on user input, and then `view(model)` statically renders the current state.
This unidirectional data flow makes UI logic incredibly predictable!
