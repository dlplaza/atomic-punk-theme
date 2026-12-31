# Atomic Punk Theme for VS Code

[![VS Code Marketplace version](https://img.shields.io/visual-studio-marketplace/v/dlplaza.atomic-punk-theme?label=VS%20Code%20Marketplace)](https://marketplace.visualstudio.com/items?itemName=dlplaza.atomic-punk-theme)
[![Installs](https://img.shields.io/visual-studio-marketplace/i/dlplaza.atomic-punk-theme)](https://marketplace.visualstudio.com/items?itemName=dlplaza.atomic-punk-theme)

**Version:** 1.0.0

The [Atomic Punk Theme](https://github.com/dlplaza/atomic-punk-theme#readme) color themes for **VS Code**:
12 variants with an underground retro punk look from the 80s and 90s. The code keeps the **Atom One**
palette many developers already know (One Dark Vivid on dark variants, a tuned Atom One Light on light
ones), and each variant adds a **core color** in subtle touches, never in your face.

## Screenshots

### Retro Dark Pink

![Retro Dark Pink: dark neutral greys with #EA005E accents](https://raw.githubusercontent.com/dlplaza/atomic-punk-theme/main/docs/screenshots/vscode/retro-dark-pink.png)

### Retro Light Pink

![Retro Light Pink: light neutral greys with #9F0E48 and #EA005E accents](https://raw.githubusercontent.com/dlplaza/atomic-punk-theme/main/docs/screenshots/vscode/retro-light-pink.png)

### Retro Dark Orange

![Retro Dark Orange: dark neutral greys with #DA3B01 accents](https://raw.githubusercontent.com/dlplaza/atomic-punk-theme/main/docs/screenshots/vscode/retro-dark-orange.png)

### Retro Light Orange

![Retro Light Orange: light neutral greys with #94320E and #DA3B01 accents](https://raw.githubusercontent.com/dlplaza/atomic-punk-theme/main/docs/screenshots/vscode/retro-light-orange.png)

### Retro Dark Green

![Retro Dark Green: dark neutral greys with #328707 accents](https://raw.githubusercontent.com/dlplaza/atomic-punk-theme/main/docs/screenshots/vscode/retro-dark-green.png)

### Retro Light Green

![Retro Light Green: light neutral greys with #275C0D and #328707 accents](https://raw.githubusercontent.com/dlplaza/atomic-punk-theme/main/docs/screenshots/vscode/retro-light-green.png)

### Retro Dark Purple

![Retro Dark Purple: dark neutral greys with #7F66CB accents](https://raw.githubusercontent.com/dlplaza/atomic-punk-theme/main/docs/screenshots/vscode/retro-dark-purple.png)

### Retro Light Purple

![Retro Light Purple: light neutral greys with #5942A0 and #7F66CB accents](https://raw.githubusercontent.com/dlplaza/atomic-punk-theme/main/docs/screenshots/vscode/retro-light-purple.png)

### Retro Dark Blue

![Retro Dark Blue: dark neutral greys with #5175C4 accents](https://raw.githubusercontent.com/dlplaza/atomic-punk-theme/main/docs/screenshots/vscode/retro-dark-blue.png)

### Retro Light Blue

![Retro Light Blue: light neutral greys with #3C5791 and #5175C4 accents](https://raw.githubusercontent.com/dlplaza/atomic-punk-theme/main/docs/screenshots/vscode/retro-light-blue.png)

### Retro Dark Basic

![Retro Dark Basic: dark neutral greys with no color at all, #EAEAEA accents](https://raw.githubusercontent.com/dlplaza/atomic-punk-theme/main/docs/screenshots/vscode/retro-dark-basic.png)

### Retro Light Basic

![Retro Light Basic: light neutral greys with no color at all, #444444 accents](https://raw.githubusercontent.com/dlplaza/atomic-punk-theme/main/docs/screenshots/vscode/retro-light-basic.png)

## Installation

### From VS Code Marketplace

1. In VS Code, open the **Extensions** view (`Ctrl+Shift+X`).
2. Search for **Atomic Punk Theme** and click **Install**.
3. Pick a variant with **Preferences: Color Theme** (`Ctrl+K Ctrl+T`).

Or get it from the [extension page](https://marketplace.visualstudio.com/items?itemName=dlplaza.atomic-punk-theme).

### From a .vsix file

1. Download `atomic-punk-theme.vsix` from the [Releases](https://github.com/dlplaza/atomic-punk-theme/releases) page,
   or build it yourself (see below).
2. In the **Extensions** view, click the `...` menu and choose **Install from VSIX...**.
3. Select the `.vsix` file.
4. Pick a variant with **Preferences: Color Theme** (`Ctrl+K Ctrl+T`).

**Requirements:** VS Code 1.80 or newer.

### Recommended font

1. Download **FiraCode** from [Nerd Fonts](https://www.nerdfonts.com/font-downloads), unzip it and
   install the **FiraCode Nerd Font Mono** files.
2. Open **Preferences: Open User Settings (JSON)** and add:

   ```json
   "editor.fontFamily": "'FiraCode Nerd Font Mono'"
   ```

## Building from source

The build script needs Windows PowerShell 5.1 (included in Windows) and Node.js.

Not on Windows? You don't need to build anything: install it from the Marketplace or download the ready-made
`.vsix` from the [Releases](https://github.com/dlplaza/atomic-punk-theme/releases) page.

```powershell
powershell -ExecutionPolicy Bypass -File editors/vscode/build.ps1
```

It writes `editors/vscode/dist/atomic-punk-theme.vsix` with `@vscode/vsce`, Microsoft's official
packaging tool. It copies the root `LICENSE` into the package while it runs and removes the copy afterwards.

> **Read the script before running it.** `-ExecutionPolicy Bypass` lets PowerShell run a script that
> Windows would otherwise block. `build.ps1` is short: it runs `vsce` and writes `editors/vscode/dist/`.

## Extension structure

```text
editors/vscode/
├── .vscodeignore                       # files left out of the .vsix
├── build.ps1                           # packages the extension into the .vsix
├── CHANGELOG.md                        # what changed in each version (the Marketplace "Changelog" tab)
├── package.json                        # extension id, name, version and the 12 themes
└── src/                                # everything the themes need
    ├── assets/atomic-punk-theme-icon.png   # extension icon (128x128)
    └── themes/                         # one file per variant
        ├── retro-dark-pink-color-theme.json    # UI colors, syntax colors and semantic colors
        ├── retro-light-pink-color-theme.json
        └── ...                                 # Orange, Green, Purple, Blue and Basic, dark and light
```

## Credits

The editor color scheme is based on the [One Dark theme](https://github.com/one-dark/jetbrains-one-dark-theme)
by Mark Skelton, licensed under the ISC License.

## License

[MIT](https://github.com/dlplaza/atomic-punk-theme/blob/main/LICENSE) © 2026 dlplaza. The One Dark notice
is included in the [LICENSE](https://github.com/dlplaza/atomic-punk-theme/blob/main/LICENSE) file.
