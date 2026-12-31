# Atomic Punk Theme

IDE themes with an underground retro punk look from the 80s and 90s.

The code always keeps the **Atom One** palette many developers already know: One Dark Vivid on dark
variants and a tuned Atom One Light on light ones. What changes from one variant to another is the IDE
itself: a light or dark base and a **core color** that shows up in subtle touches, never in your face
(or no color at all, in the Basic variants).

## Editors

| Editor | Version | Get it | Details |
|--------|---------|--------|---------|
| IntelliJ IDEA and the other JetBrains IDEs | 1.5.1 | [JetBrains Marketplace](https://plugins.jetbrains.com/plugin/37488-atomic-punk-theme) | [editors/intellij/README.md](editors/intellij/README.md) |
| VS Code | 1.0.0 | [VS Code Marketplace](https://marketplace.visualstudio.com/items?itemName=dlplaza.atomic-punk-theme) | [editors/vscode/README.md](editors/vscode/README.md) |

Each editor has its own README with its screenshots, installation steps and version.

## Variants

| Variant            | Base               | Core color (primary / secondary) |
|--------------------|--------------------|----------------------------------|
| Retro Dark Pink    | Dark neutral grey  | `#EA005E` / `#9F0E48`            |
| Retro Light Pink   | Light neutral grey | `#EA005E` / `#9F0E48`            |
| Retro Dark Orange  | Dark neutral grey  | `#DA3B01` / `#94320E`            |
| Retro Light Orange | Light neutral grey | `#DA3B01` / `#94320E`            |
| Retro Dark Green   | Dark neutral grey  | `#328707` / `#275C0D`            |
| Retro Light Green  | Light neutral grey | `#328707` / `#275C0D`            |
| Retro Dark Purple  | Dark neutral grey  | `#7F66CB` / `#5942A0`            |
| Retro Light Purple | Light neutral grey | `#7F66CB` / `#5942A0`            |
| Retro Dark Blue    | Dark neutral grey  | `#5175C4` / `#3C5791`            |
| Retro Light Blue   | Light neutral grey | `#5175C4` / `#3C5791`            |
| Retro Dark Basic   | Dark neutral grey  | `#EAEAEA` / `#ADADAD`            |
| Retro Light Basic  | Light neutral grey | `#444444` / `#6F6F6F`            |

## Core color

Every color comes as a pair, shared by its dark and light variants:

- **Primary:** the color that names the variant.
- **Secondary:** a darker shade born from the primary (same hue).

Each base gives the most important state the color that reads best on it:

| Base  | Focused and active states, links | Unfocused states |
|-------|----------------------------------|------------------|
| Dark  | primary                          | secondary        |
| Light | secondary                        | primary          |

The one exception is the line under tabs (editor tabs and tool windows such as Terminal or Debug):
it is the same on every base, primary when focused and secondary when unfocused.

The **Basic** variants are for those who want no color at all. Each base has its own grey: it goes on
everything focused and active on both bases (tabs included), and unfocused states get a softer grey.
On a light base the darker grey is the one that stands out, so nothing is swapped.

A beautiful core color is useless if the IDE is hard to read.

## Design rules

- **Familiar code colors:** One Dark Vivid on dark variants, Atom One Light on light ones, tuned so every
  color keeps at least 4:1 contrast on its background.
- **Easy-to-follow brackets:** brackets, braces and parentheses in the theme's yellow.
- **Neutral greys:** no blue or green tint in the UI greys.
- **Easy on the eyes:** light variants use a light grey instead of white, to cut glare.
- **The core color stays subtle:** focus, accents and the editor's own icons, never large areas.
- **Same intensity in every color:** every core color is as intense as the pink (3.4:1 contrast on the
  dark editor background), so no color stands out more than another.
- **Git colors keep their usual meaning:** green for added, blue for modified, red for conflicts and
  untracked, grey for ignored, with a soft neon touch.

## Recommended font

The themes are designed and tested with **FiraCode Nerd Font Mono**, from
[Nerd Fonts](https://www.nerdfonts.com/font-downloads). It is free (SIL Open Font License) and has
thin strokes, so the code colors read clearly without tiring your eyes: a heavier font makes the same
colors look stronger.

Each editor's README explains how to set it.

## Project structure

```text
atomic-punk-theme/
├── docs/screenshots/               # screenshots, one folder per editor
│   ├── intellij/
│   └── vscode/
├── editors/                        # one folder per editor
│   ├── intellij/                   # JetBrains plugin (see editors/intellij/README.md)
│   └── vscode/                     # VS Code extension (see editors/vscode/README.md)
└── LICENSE                         # MIT, plus the One Dark ISC notice
```

## Credits

The editor color scheme is based on the [One Dark theme](https://github.com/one-dark/jetbrains-one-dark-theme)
by Mark Skelton, licensed under the ISC License.

## License

[MIT](LICENSE) © 2026 dlplaza. The One Dark notice is included in the [LICENSE](LICENSE) file.
