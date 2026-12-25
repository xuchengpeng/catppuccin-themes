;;; catppuccin-macchiato-theme.el --- Catppuccin macchiato. -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:

(require 'catppuccin-themes)

(defconst catppuccin-macchiato-palette
  (modus-themes-generate-palette
   (catppuccin-themes-generate-palette
    '((rosewater "#f4dbd6")
      (flamingo "#f0c6c6")
      (pink "#f5bde6")
      (mauve "#c6a0f6")
      (red "#ed8796")
      (maroon "#ee99a0")
      (peach "#f5a97f")
      (yellow "#eed49f")
      (green "#a6da95")
      (teal "#8bd5ca")
      (sky "#91d7e3")
      (sapphire "#7dc4e4")
      (blue "#8aadf4")
      (lavender "#b7bdf8")
      (text "#cad3f5")
      (subtext1 "#b8c0e0")
      (subtext0 "#a5adcb")
      (overlay2 "#939ab7")
      (overlay1 "#8087a2")
      (overlay0 "#6e738d")
      (surface2 "#5b6078")
      (surface1 "#494d64")
      (surface0 "#363a4f")
      (base "#24273a")
      (mantle "#1e2030")
      (crust "#181926")))
   nil
   nil
   catppuccin-themes-palette-common)
  "Catppuccin macchiato palette.")

(defcustom catppuccin-macchiato-palette-overrides nil
  "Overrides for `catppuccin-macchiato-palette'."
  :group 'catppuccin-themes
  :type '(repeat (list symbol (choice symbol string)))
  :link '(info-link "(modus-themes) Palette overrides"))

(modus-themes-theme
 'catppuccin-macchiato
 'catppuccin-themes
 "Catppuccin macchiato"
 'dark
 'catppuccin-macchiato-palette
 nil
 'catppuccin-macchiato-palette-overrides
 'catppuccin-themes-custom-faces)

(provide 'catppuccin-macchiato-theme)
;;; catppuccin-macchiato-theme.el ends here
