;;; catppuccin-themes.el --- Catppuccin themes. -*- lexical-binding: t; -*-

;; Package-Requires: ((emacs "29.1") (modus-themes "5.0.0"))
;; Keywords: faces, themes

;;; Commentary:
;;; Catppuccin themes implemented as derivatives of the Modus themes.
;;; Code:

(require 'cl-lib)
(require 'subr-x)
(require 'modus-themes)

(defgroup catppuccin-themes nil
  "Catppuccin themes."
  :group 'faces)

(defconst catppuccin-themes-with-properties
  '((catppuccin-latte catppuccin-themes "Catppuccin latte" light catppuccin-latte-palette nil catppuccin-latte-palette-overrides)
    (catppuccin-frappe catppuccin-themes "Catppuccin frappe" dark catppuccin-frappe-palette nil catppuccin-frappe-palette-overrides)
    (catppuccin-macchiato catppuccin-themes "Catppuccin macchiato" dark catppuccin-macchiato-palette nil catppuccin-macchiato-palette-overrides)
    (catppuccin-mocha catppuccin-themes "Catppuccin mocha" dark catppuccin-mocha-palette nil catppuccin-mocha-palette-overrides))
  "Properties of the Catppuccin themes.")

(defvar catppuccin-themes--declared-p nil)

(defun catppuccin-themes-declare-themes ()
  "Declare the Catppuccin themes."
  (unless catppuccin-themes--declared-p
    (dolist (theme catppuccin-themes-with-properties)
      (apply #'modus-themes-declare theme)
      (modus-themes-register (car theme)))
    (setq catppuccin-themes--declared-p t)))

(catppuccin-themes-declare-themes)

(defconst catppuccin-themes-palette-common
  '(
    (fringe unspecified)
    (fg-region unspecified)
    (bg-diff-context bg-dim)

    (bg-tab-bar bg-alt)
    (bg-tab-current bg-main)
    (bg-tab-other bg-inactive)

    (fg-link-symbolic sky)
    (underline-link blue)
    (underline-link-visited lavender)
    (underline-link-symbolic sky)

    (bg-mode-line-active bg-alt)
    (bg-mode-line-inactive bg-dim)
    (fg-mode-line-active fg-main)
    (fg-mode-line-inactive fg-dim)
    (border-mode-line-active bg-mode-line-active)
    (border-mode-line-inactive bg-mode-line-inactive)

    (bg-line-number-active unspecified)
    (fg-line-number-active lavender)
    (bg-line-number-inactive unspecified)

    (bg-prominent-err bg-err)
    (bg-prominent-warning bg-warning)
    (bg-prominent-note bg-info)
    (fg-prominent-err err)
    (fg-prominent-warning warning)
    (fg-prominent-note info)

    (bg-space unspecified)
    (fg-space border)

    (bg-active-argument bg-warning)
    (fg-active-argument warning)
    (bg-active-value bg-info)
    (fg-active-value info)

    (bg-mark-delete bg-err)
    (fg-mark-delete err)
    (bg-mark-select bg-info)
    (fg-mark-select info)
    (bg-mark-other bg-warning)
    (fg-mark-other warning)

    (bg-search-current bg-red-intense)
    (fg-search-current fg-main)
    (bg-search-lazy bg-cyan-intense)
    (fg-search-lazy fg-main)
    (bg-search-static bg-yellow-nuanced)
    (fg-search-static fg-main)
    (bg-search-replace bg-yellow-subtle)
    (fg-search-replace fg-main)
    (bg-search-rx-group-0 bg-blue-subtle)
    (fg-search-rx-group-0 fg-main)
    (bg-search-rx-group-1 bg-green-subtle)
    (fg-search-rx-group-1 fg-main)
    (bg-search-rx-group-2 bg-red-subtle)
    (fg-search-rx-group-2 fg-main)
    (bg-search-rx-group-3 bg-magenta-subtle)
    (fg-search-rx-group-3 fg-main)

    (fg-completion-match-0 accent-0)
    (fg-completion-match-1 accent-1)
    (fg-completion-match-2 accent-2)
    (fg-completion-match-3 accent-3)

    (fg-heading-0 fg-main)
    (fg-heading-1 rainbow-0)
    (fg-heading-2 rainbow-1)
    (fg-heading-3 rainbow-2)
    (fg-heading-4 rainbow-3)
    (fg-heading-5 rainbow-4)
    (fg-heading-6 rainbow-5)
    (fg-heading-7 rainbow-6)
    (fg-heading-8 rainbow-7)

    (bracket overlay2)
    (delimiter overlay2)
    (docmarkup subtext0)
    (number peach)
    (operator sky)
    (property blue)

    (err red)
    (warning yellow)
    (info teal)
    (underline-err red)
    (underline-warning yellow)
    (underline-note teal)
    (modeline-err red)
    (modeline-warning yellow)
    (modeline-info teal)

    (fg-link blue)
    (fg-link-visited lavender)
    (name mauve)
    (keybind blue)
    (identifier yellow)
    (fg-prompt blue)

    (builtin red)
    (comment overlay2)
    (constant peach)
    (fnname blue)
    (fnname-call blue)
    (keyword mauve)
    (preprocessor rosewater)
    (docstring overlay2)
    (string green)
    (type yellow)
    (variable fg-main)
    (variable-use fg-main)
    (rx-backslash pink)
    (rx-construct pink)

    (accent-0 blue)
    (accent-1 mauve)
    (accent-2 teal)
    (accent-3 peach)

    (date-common teal)
    (date-deadline red)
    (date-deadline-subtle maroon)
    (date-event fg-alt)
    (date-holiday red)
    (date-holiday-other blue)
    (date-now fg-main)
    (date-range fg-alt)
    (date-scheduled yellow)
    (date-scheduled-subtle yellow)
    (date-weekday teal)
    (date-weekend mauve)

    (fg-prose-code teal)
    (prose-done green)
    (fg-prose-macro mauve)
    (prose-metadata fg-dim)
    (prose-metadata-value fg-alt)
    (prose-table fg-alt)
    (prose-table-formula peach)
    (prose-tag blue)
    (prose-todo peach)
    (fg-prose-verbatim green)

    (mail-cite-0 teal)
    (mail-cite-1 green)
    (mail-cite-2 blue)
    (mail-cite-3 mauve)
    (mail-part teal)
    (mail-recipient blue)
    (mail-subject fg-main)
    (mail-other fg-alt)

    (rainbow-0 red)
    (rainbow-1 peach)
    (rainbow-2 yellow)
    (rainbow-3 green)
    (rainbow-4 sapphire)
    (rainbow-5 lavender)
    (rainbow-6 mauve)
    (rainbow-7 maroon)
    (rainbow-8 blue))
  "Palette mappings shared by all Catppuccin themes.")

(defun catppuccin-themes-generate-palette (base-colors)
  "Generate the Catppuccin palette entries from BASE-COLORS."
  (let* ((c (lambda (name)
              (or (car (alist-get name base-colors))
                  (error "Catppuccin palette lacks `%s'" name))))
         (bl (lambda (fg bg alpha)
               (modus-themes-generate-color-blend
                (funcall c fg) (funcall c bg) alpha)))
         (hues '((red red peach maroon maroon)
                 (green green yellow teal green)
                 (yellow yellow peach green yellow)
                 (blue blue lavender sky blue)
                 (magenta mauve pink lavender mauve)
                 (cyan teal sky teal teal)))
         (named
          (append
           `((bg-main ,(funcall c 'base))
             (bg-dim ,(funcall c 'mantle))
             (bg-alt ,(funcall c 'crust))
             (fg-main ,(funcall c 'text))
             (fg-dim ,(funcall c 'overlay1))
             (fg-alt ,(funcall c 'subtext1))
             (bg-active ,(funcall c 'surface1))
             (bg-inactive ,(funcall c 'surface0))
             (border ,(funcall c 'overlay0))
             (cursor ,(funcall c 'rosewater))
             (bg-completion ,(funcall c 'surface0))
             (bg-popup ,(funcall c 'mantle))
             (bg-hover ,(funcall c 'surface0))
             (bg-hover-secondary ,(funcall c 'surface1))
             (bg-hl-line ,(funcall bl 'text 'base 0.10))
             (bg-paren-match ,(funcall c 'surface1))
             (bg-paren-expression ,(funcall c 'surface0))
             (fg-paren-match ,(funcall c 'sky))
             (bg-region ,(funcall bl 'overlay2 'base 0.25))
             (bg-err ,(funcall bl 'red 'base 0.20))
             (bg-warning ,(funcall bl 'yellow 'base 0.20))
             (bg-info ,(funcall bl 'teal 'base 0.20))
             (magenta ,(funcall c 'mauve))
             (cyan ,(funcall c 'teal)))
           (cl-loop for (name base warmer cooler faint) in hues
                    nconc `(
                            (,(intern (format "%s-warmer" name)) ,(funcall c warmer))
                            (,(intern (format "%s-cooler" name)) ,(funcall c cooler))
                            (,(intern (format "%s-faint" name)) ,(funcall c faint))
                            (,(intern (format "%s-intense" name)) ,(funcall c base))))
           (cl-loop for (name accent) in '((red red) (green green) (yellow yellow)
                                           (blue blue) (magenta mauve) (cyan teal))
                    nconc `((,(intern (format "bg-%s-intense" name)) ,(funcall bl accent 'base 0.30))
                            (,(intern (format "bg-%s-subtle" name)) ,(funcall bl accent 'base 0.20))
                            (,(intern (format "bg-%s-nuanced" name)) ,(funcall bl accent 'base 0.10))))
           (cl-loop for (name accent) in '((added green) (changed blue) (removed red))
                    nconc `((,(intern (format "bg-%s" name)) ,(funcall bl accent 'base 0.15))
                            (,(intern (format "bg-%s-faint" name)) ,(funcall bl accent 'base 0.10))
                            (,(intern (format "bg-%s-refine" name)) ,(funcall bl accent 'base 0.25))
                            (,(intern (format "bg-%s-fringe" name)) ,(funcall c accent))
                            (,(intern (format "fg-%s" name)) ,(funcall c accent))
                            (,(intern (format "fg-%s-intense" name)) ,(funcall c accent)))))))
    (append named base-colors)))

(defconst catppuccin-themes-custom-faces
  '(`(success ((,c :inherit modus-themes-bold :foreground ,green)))
    `(diff-header ((,c :foreground ,blue)))
    `(diff-file-header ((,c :inherit modus-themes-bold :foreground ,pink)))
    `(diff-hunk-header ((,c :inherit modus-themes-bold :foreground ,peach)))
    `(diff-index ((,c :inherit modus-themes-slant :foreground ,overlay2))))
  "Custom faces for the Catppuccin themes.")

;;;###autoload
(define-minor-mode catppuccin-themes-take-over-modus-themes-mode
  "When enabled, all Modus themes commands consider only Catppuccin themes."
  :global t
  :init-value nil)

(cl-defmethod modus-themes-get-themes (&context (catppuccin-themes-take-over-modus-themes-mode (eql t)))
  "Return Catppuccin themes when take-over mode is enabled."
  (if-let* ((themes (modus-themes-get-all-known-themes 'catppuccin-themes))
            (sorted-a-z (sort themes #'string-lessp))
            (sorted-light-dark (modus-themes-sort sorted-a-z 'light)))
      sorted-light-dark
    (modus-themes-sort (sort (mapcar #'car catppuccin-themes-with-properties) #'string-lessp) 'light)))

;;;; Convenience commands

;;;###autoload (autoload 'catppuccin-themes-toggle "catppuccin-themes")
(modus-themes-define-derivative-command catppuccin-themes toggle)

;;;###autoload (autoload 'catppuccin-themes-select "catppuccin-themes")
(modus-themes-define-derivative-command catppuccin-themes select)

;;;###autoload (autoload 'catppuccin-themes-select-light "catppuccin-themes")
(modus-themes-define-derivative-command catppuccin-themes select-light)

;;;###autoload (autoload 'catppuccin-themes-select-dark "catppuccin-themes")
(modus-themes-define-derivative-command catppuccin-themes select-dark)

;;;###autoload (autoload 'catppuccin-themes-rotate "catppuccin-themes")
(modus-themes-define-derivative-command catppuccin-themes rotate)

;;;###autoload (autoload 'catppuccin-themes-rotate-light "catppuccin-themes")
(modus-themes-define-derivative-command catppuccin-themes rotate-light)

;;;###autoload (autoload 'catppuccin-themes-rotate-dark "catppuccin-themes")
(modus-themes-define-derivative-command catppuccin-themes rotate-dark)

;;;###autoload (autoload 'catppuccin-themes-list-colors "catppuccin-themes")
(modus-themes-define-derivative-command catppuccin-themes list-colors)

;;;###autoload (autoload 'catppuccin-themes-list-colors-current "catppuccin-themes")
(modus-themes-define-derivative-command catppuccin-themes list-colors-current)

;;;###autoload (autoload 'catppuccin-themes-load-random "catppuccin-themes")
(modus-themes-define-derivative-command catppuccin-themes load-random)

;;;###autoload (autoload 'catppuccin-themes-load-random-light "catppuccin-themes")
(modus-themes-define-derivative-command catppuccin-themes load-random-light)

;;;###autoload (autoload 'catppuccin-themes-load-random-dark "catppuccin-themes")
(modus-themes-define-derivative-command catppuccin-themes load-random-dark)

;;;; Add themes from package to path

;;;###autoload
(when load-file-name
  (let ((dir (file-name-directory load-file-name)))
    (unless (equal dir (expand-file-name "themes/" data-directory))
      (add-to-list 'custom-theme-load-path dir))))

(provide 'catppuccin-themes)
;;; catppuccin-themes.el ends here
