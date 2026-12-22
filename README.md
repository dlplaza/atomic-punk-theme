# Atomic Punk Theme

[![JetBrains Marketplace version](https://img.shields.io/jetbrains/plugin/v/37488?label=JetBrains%20Marketplace)](https://plugins.jetbrains.com/plugin/37488-atomic-punk-theme)
[![Downloads](https://img.shields.io/jetbrains/plugin/d/37488)](https://plugins.jetbrains.com/plugin/37488-atomic-punk-theme)

IDE themes with an underground retro punk look from the 80s and 90s.

The code always keeps the **Atom One** palette many developers already know: One Dark Vivid on dark
variants and a tuned Atom One Light on light ones. What changes from one variant to another is the IDE
itself: a light or dark base and a **core color** that shows up in subtle touches, never in your face
(or no color at all, in the Basic variants).

Available for **IntelliJ IDEA** and the other JetBrains IDEs. Support for VS Code and other editors is planned.

### Retro Dark Pink

![Retro Dark Pink: dark neutral greys with #EA005E accents](docs/screenshots/retro-dark-pink.png)

### Retro Light Pink

![Retro Light Pink: light neutral greys with #9F0E48 and #EA005E accents](docs/screenshots/retro-light-pink.png)

### Retro Dark Orange

![Retro Dark Orange: dark neutral greys with #DA3B01 accents](docs/screenshots/retro-dark-orange.png)

### Retro Light Orange

![Retro Light Orange: light neutral greys with #94320E and #DA3B01 accents](docs/screenshots/retro-light-orange.png)

### Retro Dark Green

![Retro Dark Green: dark neutral greys with #328707 accents](docs/screenshots/retro-dark-green.png)

### Retro Light Green

![Retro Light Green: light neutral greys with #275C0D and #328707 accents](docs/screenshots/retro-light-green.png)

### Retro Dark Purple

![Retro Dark Purple: dark neutral greys with #7F66CB accents](docs/screenshots/retro-dark-purple.png)

### Retro Light Purple

![Retro Light Purple: light neutral greys with #5942A0 and #7F66CB accents](docs/screenshots/retro-light-purple.png)

### Retro Dark Blue

![Retro Dark Blue: dark neutral greys with #5175C4 accents](docs/screenshots/retro-dark-blue.png)

### Retro Light Blue

![Retro Light Blue: light neutral greys with #3C5791 and #5175C4 accents](docs/screenshots/retro-light-blue.png)

### Retro Dark Basic

![Retro Dark Basic: dark neutral greys with no color at all, #EAEAEA accents](docs/screenshots/retro-dark-basic.png)

### Retro Light Basic

![Retro Light Basic: light neutral greys with no color at all, #444444 accents](docs/screenshots/retro-light-basic.png)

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
- **Neutral greys:** no blue or green tint in the UI greys.
- **Easy on the eyes:** light variants use a light grey instead of white, to cut glare.
- **The core color stays subtle:** focus, accents and IntelliJ's own icons, never large areas.
- **Same intensity in every color:** every core color is as intense as the pink (3.4:1 contrast on the
  dark editor background), so no color stands out more than another.
- **Git colors keep their usual meaning:** green for added, blue for modified, red for conflicts and
  untracked, grey for ignored, with a soft neon touch.

## Installation

### From JetBrains Marketplace

1. In the IDE, open **Settings | Plugins | Marketplace**.
2. Search for **Atomic Punk Theme** and click **Install**.
3. Pick a variant in **Settings | Appearance & Behavior | Appearance | Theme**.

Or get it from the [plugin page](https://plugins.jetbrains.com/plugin/37488-atomic-punk-theme).

### From disk

1. Download `atomic-punk-theme.jar` from the [Releases](https://github.com/dlplaza/atomic-punk-theme/releases) page,
   or build it yourself (see below).
2. In the IDE, open **Settings | Plugins**, click the gear icon and choose **Install Plugin from Disk...**.
3. Select the `.jar` file and restart the IDE if asked.
4. Pick a variant in **Settings | Appearance & Behavior | Appearance | Theme**.

**Requirements:** a JetBrains IDE 2025.3 or newer.

## Building from source

The build script needs Windows PowerShell 5.1 (included in Windows). The plugin itself works on any operating system.

```powershell
powershell -ExecutionPolicy Bypass -File build.ps1
```

The script packages `src/` into `dist/atomic-punk-theme.jar`.

> **Read the script before running it.** `-ExecutionPolicy Bypass` lets PowerShell run a script that
> Windows would otherwise block. `build.ps1` is short and only reads `src/` and `LICENSE`, and writes `dist/`.

## Project structure

```text
atomic-punk-theme/
├── build.ps1                           # packages src/ into the plugin .jar
├── docs/screenshots/                   # README and Marketplace screenshots (not in the .jar)
└── src/                                # everything here goes into the .jar
    ├── META-INF/
    │   ├── plugin.xml                  # plugin id, name, description and themes
    │   └── pluginIcon.svg              # plugin icon (40x40)
    └── themes/                         # one folder per theme, with its two files
        ├── retro-dark-pink/
        │   ├── retro-dark-pink.theme.json  # UI theme: panels, tabs, buttons...
        │   └── retro-dark-pink.xml         # editor color scheme: code, gutter, git colors...
        ├── retro-light-pink/           # light variant: the same two files
        ├── retro-*-orange/             # Orange variants, with the #DA3B01 core
        ├── retro-*-green/              # Green variants, with the #328707 core
        ├── retro-*-purple/             # Purple variants, with the #7F66CB core
        ├── retro-*-blue/               # Blue variants, with the #5175C4 core
        └── retro-*-basic/              # Basic variants: no color, #EAEAEA (dark) and #444444 (light) greys
```

## Credits

The editor color scheme is based on the [One Dark theme](https://github.com/one-dark/jetbrains-one-dark-theme)
by Mark Skelton, licensed under the ISC License.

## License

[MIT](LICENSE) © 2026 dlplaza. The One Dark notice is included in the [LICENSE](LICENSE) file.
