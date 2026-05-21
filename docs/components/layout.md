# Layout & Structure Components

These components form the backbone of any application structure in Zentui.

## `Layout`
Handles assembling multiple strings into horizontal or vertical stacks.

```zenc
let a = Panel::new("Left");
let b = Panel::new("Right");
let row = Layout::join_horizontal(a.view(), b.view());
```

## `Panel`
Draws a bordered box around content. Supports padding, margins, and custom RGB colors.

```zenc
let panel = Panel::new("Content")
                .with_border_color(255, 0, 0)
                .with_padding(2);
```

## `Header` & `Footer`
Specialized full-width layout blocks designed to stick to the top or bottom of the screen.

## `Separator`
Draws a horizontal line (`─`) to separate content visually. Can optional have a label in the middle.
```zenc
let sep = Separator::new(50).with_label("Settings");
```
