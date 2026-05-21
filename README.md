# Zentui

**A Terminal User Interface (TUI) component library written in Zen C.**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Language: Zen C](https://img.shields.io/badge/Language-Zen_C-blue.svg)](https://github.com/zenc-lang)
[![Status: Beta](https://img.shields.io/badge/Status-Beta-brightgreen.svg)]()

Zentui is a suite of UI components designed to make building console applications simpler. It includes components like text inputs, tree views, data tables, equalizers, and modals.

## Features

- **Component Library**: Over 30 components available.
- **Layouts**: Horizontal/vertical joins, absolute alignments, and flex styling.
- **Interactions**: Support for hover, focus, text entry, and custom keybindings.
- **Audio & Visualizers**: Built-in VU meters, waveforms, equalizers, and circular knobs.
- **Terminal Colors**: Fully supports Truecolor (`\033[38;2;R;G;Bm`).

## Quick Start

1. **Prerequisites**: Make sure you have the Zen C (`zc`) compiler installed.
2. **Clone the Repo**:
   ```bash
   git clone https://github.com/TrisH0x2A/zentui.git
   cd zentui
   ```
3. **Run the Demos**:
   We have compiled a series of demos to showcase Zentui.
   ```bash
   # Make sure the script is executable
   chmod +x scripts/run_demo.sh
   
   # Launch the demo runner
   ./scripts/run_demo.sh
   ```

## Documentation

Read the documentation to start building your own TUIs:

- **[Getting Started](docs/getting_started.md)** - Setting up your first app
- **[Architecture](docs/architecture.md)** - Understanding the `raw {}` rendering loop
- **Component Categories**:
  - [Layout & Structure](docs/components/layout.md) (Panels, Headers, Separators)
  - [Form Inputs](docs/components/inputs.md) (Text, Password, Toggle, Select)
  - [Data Display](docs/components/data.md) (Lists, Tables, Tree Views, Scroll Areas)
  - [Indicators & Alerts](docs/components/display.md) (Gauges, Sliders, Badges, Modals)
  - [Audio / Music](docs/components/audio.md) (Visualizers, Equalizers, Knobs)

## Example Projects

Check out these real-world applications built with Zentui:
- **[ZTune](https://github.com/TrisH0x2A/ztune)** - A CLI music player for YouTube featuring spectrum analyzers.

## Contributing

We welcome contributions. Please see our [Contributing Guidelines](CONTRIBUTING.md) to get started on creating new components or improving existing ones.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
Author: TrisH0x2A
