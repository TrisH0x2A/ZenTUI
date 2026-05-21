# Getting Started with Zentui

Zentui is incredibly easy to set up for any Zen C project!

## Prerequisites
- The `zc` (Zen C) compiler installed on your system.
- Basic understanding of Zen C `struct` and `impl` syntax.

## Installation

1. Simply clone or copy the `core/` and `components/` folders into your project directory.
2. Include the master file in your `.zc` program:
   ```zenc
   import "zentui.zc"
   ```

## Your First TUI Application

Here is a minimal "Hello World" application using Zentui:

```zenc
import "zentui.zc"

fn main() -> int {
    let p = Program::new();
    p.init();
    
    // Create a simple header
    let header = Header::new("My First Zentui App", "Welcome to the TUI", 80);
    
    // Create a panel and style its border
    let panel = Panel::new("Greetings", 80).color(100, 200, 255);
    
    // Wrap text content inside the panel
    let panel_view = panel.wrap(Style::new().render("Hello, World!"));
                    
    // Combine them vertically
    let layout = Layout::join_vertical(header.view(), panel_view);
    
    // Render the layout to the terminal
    p.render(layout);
    
    // Wait for the user to press 'q'
    loop {
        let msg = p.poll_msg();
        if msg.key == 'q' {
            break;
        }
    }
    
    p.shutdown();
    return 0;
}
```

Compile it with `zc main.zc -o myapp` and enjoy your beautiful TUI!
