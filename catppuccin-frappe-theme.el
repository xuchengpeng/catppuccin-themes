;;; catppuccin-frappe-theme.el --- Catppuccin frappe. -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:

(require 'catppuccin-themes)

(defconst catppuccin-frappe-palette
  (modus-themes-generate-palette
   (catppuccin-themes-generate-palette
    '((rosewater "#f2d5cf")
      (flamingo "#eebebe")
      (pink "#f4b8e4")
      (mauve "#ca9ee6")
      (red "#e78284")
      (maroon "#ea999c")
      (peach "#ef9f76")
      (yellow "#e5c890")
      (green "#a6d189")
      (teal "#81c8be")
      (sky "#99d1db")
      (sapphire "#85c1dc")
      (blue "#8caaee")
      (lavender "#babbf1")
      (text "#c6d0f5")
      (subtext1 "#b5bfe2")
      (subtext0 "#a5adce")
      (overlay2 "#949cbb")
      (overlay1 "#838ba7")
      (overlay0 "#737994")
      (surface2 "#626880")
      (surface1 "#51576d")
      (surface0 "#414559")
      (base "#303446")
      (mantle "#292c3c")
      (crust "#232634")))
   nil
   nil
   catppuccin-themes-palette-common)
  "Catppuccin frappe palette.")

(defcustom catppuccin-frappe-palette-overrides nil
  "Overrides for `catppuccin-frappe-palette'."
  :group 'catppuccin-themes
  :type '(repeat (list symbol (choice symbol string)))
  :link '(info-link "(modus-themes) Palette overrides"))

(modus-themes-theme
 'catppuccin-frappe
 'catppuccin-themes
 "Catppuccin frappe"
 'dark
 'catppuccin-frappe-palette
 nil
 'catppuccin-frappe-palette-overrides
 'catppuccin-themes-custom-faces)

(provide 'catppuccin-frappe-theme)
;;; catppuccin-frappe-theme.el ends here
