# Atomic Punk Theme for JetBrains IDEs

[![JetBrains Marketplace version](https://img.shields.io/jetbrains/plugin/v/37488?label=JetBrains%20Marketplace)](https://plugins.jetbrains.com/plugin/37488-atomic-punk-theme)
[![Downloads](https://img.shields.io/jetbrains/plugin/d/37488)](https://plugins.jetbrains.com/plugin/37488-atomic-punk-theme)

**Version:** 1.5.1

The [Atomic Punk Theme](../../README.md) plugin for **IntelliJ IDEA** and the other JetBrains IDEs: 12 variants,
each one a UI theme plus its editor color scheme.

## Screenshots

### Retro Dark Pink

![Retro Dark Pink: dark neutral greys with #EA005E accents](../../docs/screenshots/intellij/retro-dark-pink.png)

### Retro Light Pink

![Retro Light Pink: light neutral greys with #9F0E48 and #EA005E accents](../../docs/screenshots/intellij/retro-light-pink.png)

### Retro Dark Orange

![Retro Dark Orange: dark neutral greys with #DA3B01 accents](../../docs/screenshots/intellij/retro-dark-orange.png)

### Retro Light Orange

![Retro Light Orange: light neutral greys with #94320E and #DA3B01 accents](../../docs/screenshots/intellij/retro-light-orange.png)

### Retro Dark Green

![Retro Dark Green: dark neutral greys with #328707 accents](../../docs/screenshots/intellij/retro-dark-green.png)

### Retro Light Green

![Retro Light Green: light neutral greys with #275C0D and #328707 accents](../../docs/screenshots/intellij/retro-light-green.png)

### Retro Dark Purple

![Retro Dark Purple: dark neutral greys with #7F66CB accents](../../docs/screenshots/intellij/retro-dark-purple.png)

### Retro Light Purple

![Retro Light Purple: light neutral greys with #5942A0 and #7F66CB accents](../../docs/screenshots/intellij/retro-light-purple.png)

### Retro Dark Blue

![Retro Dark Blue: dark neutral greys with #5175C4 accents](../../docs/screenshots/intellij/retro-dark-blue.png)

### Retro Light Blue

![Retro Light Blue: light neutral greys with #3C5791 and #5175C4 accents](../../docs/screenshots/intellij/retro-light-blue.png)

### Retro Dark Basic

![Retro Dark Basic: dark neutral greys with no color at all, #EAEAEA accents](../../docs/screenshots/intellij/retro-dark-basic.png)

### Retro Light Basic

![Retro Light Basic: light neutral greys with no color at all, #444444 accents](../../docs/screenshots/intellij/retro-light-basic.png)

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

### Recommended font

1. Download **FiraCode** from [Nerd Fonts](https://www.nerdfonts.com/font-downloads), unzip it and
   install the **FiraCode Nerd Font Mono** files.
2. In the IDE, open **Settings | Editor | Font** and pick **FiraCode Nerd Font Mono**.

## Building from source

The build script needs Windows PowerShell 5.1 (included in Windows). The plugin itself works on any operating system.

Not on Windows? You don't need to build anything: install it from the Marketplace or download the ready-made
`.jar` from the [Releases](https://github.com/dlplaza/atomic-punk-theme/releases) page.

```powershell
powershell -ExecutionPolicy Bypass -File editors/intellij/build.ps1
```

The script packages `editors/intellij/src/` into `editors/intellij/dist/atomic-punk-theme.jar`.

> **Read the script before running it.** `-ExecutionPolicy Bypass` lets PowerShell run a script that
> Windows would otherwise block. `build.ps1` is short and only reads `editors/intellij/src/` and `LICENSE`, and writes `editors/intellij/dist/`.

## Plugin structure

```text
editors/intellij/
├── build.ps1                       # packages src/ into the plugin .jar
└── src/                            # everything here goes into the .jar
    ├── META-INF/
    │   ├── plugin.xml              # plugin id, name, version, description and themes
    │   └── pluginIcon.svg          # plugin icon (40x40)
    └── themes/                     # one folder per theme, with its two files
        ├── retro-dark-pink/
        │   ├── retro-dark-pink.theme.json  # UI theme: panels, tabs, buttons...
        │   └── retro-dark-pink.xml         # editor color scheme: code, gutter, git colors...
        ├── retro-light-pink/       # light variant: the same two files
        ├── retro-*-orange/         # Orange variants, with the #DA3B01 core
        ├── retro-*-green/          # Green variants, with the #328707 core
        ├── retro-*-purple/         # Purple variants, with the #7F66CB core
        ├── retro-*-blue/           # Blue variants, with the #5175C4 core
        └── retro-*-basic/          # Basic variants: no color, #EAEAEA (dark) and #444444 (light) greys
```

Screenshots live in [`docs/screenshots/intellij/`](../../docs/screenshots/intellij) (not in the .jar).

## Credits

The editor color scheme is based on the [One Dark theme](https://github.com/one-dark/jetbrains-one-dark-theme)
by Mark Skelton, licensed under the ISC License.

## License

[MIT](../../LICENSE) © 2026 dlplaza. The One Dark notice is included in the [LICENSE](../../LICENSE) file.
