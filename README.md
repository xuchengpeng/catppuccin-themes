# catppuccin-themes

[![Last commit](https://img.shields.io/github/last-commit/xucp/catppuccin-themes?style=flat-square)](https://github.com/xucp/catppuccin-themes/pulse)
[![License](https://img.shields.io/github/license/xucp/catppuccin-themes?style=flat-square)](https://github.com/xucp/catppuccin-themes/blob/main/LICENSE)
[![Repo size](https://img.shields.io/github/repo-size/xucp/catppuccin-themes?style=flat-square)](https://github.com/xucp/catppuccin-themes)
[![Made for Emacs](https://img.shields.io/badge/Made_for-Emacs-blueviolet.svg?style=flat-square)](https://www.gnu.org/software/emacs/)

[Catppuccin](https://github.com/catppuccin/catppuccin) themes for GNU Emacs, built as derivatives of [modus-themes](https://github.com/protesilaos/modus-themes) (5.0 or newer). The color palettes follow the [Catppuccin style guide](https://github.com/catppuccin/catppuccin/blob/main/docs/style-guide.md).

Four flavors are included:

- `catppuccin-latte` — light theme
- `catppuccin-frappe` — dark theme
- `catppuccin-macchiato` — dark theme
- `catppuccin-mocha` — dark theme

Each flavor defines the complete Catppuccin base palette, including `base`, `mantle`, `crust`, `surface0`–`surface2`, `overlay0`–`overlay2`, `text`, `subtext0`–`subtext1`, and the accent colors.

## Install

Load a theme in your configuration:

```elisp
(use-package catppuccin-themes
  :vc (:url "https://github.com/xucp/catppuccin-themes")
  :config
  (setq modus-themes-to-toggle '(catppuccin-latte catppuccin-mocha))
  (catppuccin-themes-take-over-modus-themes-mode 1)
  (modus-themes-load-theme 'catppuccin-latte)
  (keymap-global-set "<f5>" #'modus-themes-toggle))
```

With `catppuccin-themes-take-over-modus-themes-mode` enabled, Modus commands only consider Catppuccin themes.

The package also provides:

- `catppuccin-themes-toggle`
- `catppuccin-themes-select`, `catppuccin-themes-select-light`, `catppuccin-themes-select-dark`
- `catppuccin-themes-rotate`, `catppuccin-themes-rotate-light`, `catppuccin-themes-rotate-dark`
- `catppuccin-themes-load-random`, `catppuccin-themes-load-random-light`, `catppuccin-themes-load-random-dark`
- `catppuccin-themes-list-colors`, `catppuccin-themes-list-colors-current`

## Customize

Because the themes are Modus derivatives, you can customize them with palette overrides:

```elisp
(setq catppuccin-mocha-palette-overrides '((cursor mauve)))
```

See `modus-themes-common-palette-overrides` for the available mappings.

To add support for faces of other packages or your own faces, for example:

```elisp
(defun +catppuccin-custom-faces (&rest _)
  (modus-themes-with-colors
    (custom-set-faces
     `(echo-bar-red-face ((t :foreground ,red)))
     `(echo-bar-green-face ((t :foreground ,green)))
     `(echo-bar-yellow-face ((t :foreground ,yellow)))
     `(echo-bar-blue-face ((t :foreground ,blue)))
     `(echo-bar-magenta-face ((t :foreground ,mauve)))
     `(echo-bar-cyan-face ((t :foreground ,sky)))
     `(echo-bar-gray-face ((t :foreground ,subtext0))))))

(add-hook 'modus-themes-after-load-theme-hook #'+catppuccin-custom-faces)
```
