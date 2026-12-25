# catppuccin-themes

[![Last commit](https://img.shields.io/github/last-commit/xuchengpeng/catppuccin-themes?style=flat-square)](https://github.com/xuchengpeng/catppuccin-themes/pulse)
[![License](https://img.shields.io/github/license/xuchengpeng/catppuccin-themes?style=flat-square)](https://github.com/xuchengpeng/catppuccin-themes/blob/main/LICENSE)
[![Repo size](https://img.shields.io/github/repo-size/xuchengpeng/catppuccin-themes?style=flat-square)](https://github.com/xuchengpeng/catppuccin-themes)
[![Made for Emacs](https://img.shields.io/badge/Made_for-Emacs-blueviolet.svg?style=flat-square)](https://www.gnu.org/software/emacs/)

The themes are built on top of [modus-themes](https://github.com/protesilaos/modus-themes) (5.0 or newer). Load a theme in your configuration:

``` emacs-lisp
(use-package catppuccin-themes
  :vc (:url "https://github.com/xuchengpeng/catppuccin-themes")
  :config
  (setq modus-themes-to-toggle '(catppuccin-latte catppuccin-mocha))
  (catppuccin-themes-take-over-modus-themes-mode 1)
  (modus-themes-load-theme 'catppuccin-latte)
  (keymap-global-set "<f5>" #'modus-themes-toggle))
```

With `catppuccin-themes-take-over-modus-themes-mode` enabled, Modus
commands only consider Catppuccin themes. The package also provides
`catppuccin-themes-toggle`, `catppuccin-themes-select`,
`catppuccin-themes-rotate`, `catppuccin-themes-load-random`, and the
light/dark variants of those commands.

Because the themes are Modus derivatives, you can customize them with
palette overrides:

``` emacs-lisp
(setq catppuccin-mocha-palette-overrides '((cursor mauve)))
```

See `modus-themes-common-palette-overrides` for the available mappings.

To add support for faces of other packages or your own faces, for example:

``` emacs-lisp
(defun +themes-custom-faces (&rest _)
  (modus-themes-with-colors
    (custom-set-faces
     `(echo-bar-red-face ((t :foreground ,red)))
     `(echo-bar-green-face ((t :foreground ,green)))
     `(echo-bar-yellow-face ((t :foreground ,yellow)))
     `(echo-bar-blue-face ((t :foreground ,blue)))
     `(echo-bar-magenta-face ((t :foreground ,mauve)))
     `(echo-bar-cyan-face ((t :foreground ,sky)))
     `(echo-bar-gray-face ((t :foreground ,subtext0))))))
(add-hook 'modus-themes-after-load-theme-hook #'+themes-custom-faces)
```
