;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
;; (setq user-full-name "John Doe"
;;       user-mail-address "john@doe.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-symbol-font' -- for symbols
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
;;(setq doom-font (font-spec :family "Fira Code" :size 12 :weight 'semi-light)
;;      doom-variable-pitch-font (font-spec :family "Fira Sans" :size 13))
;;
;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
(setq doom-theme 'doom-one)

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type t)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/workspace/org/")

;; `:` runs the same as `M-x` (e.g. `consult-M-x`).  Vim-style actions are
;; separate commands you invoke by name: `M-x w`, `M-x q`, `M-x wq`, …
(defun w ()
  "Save current buffer (vim :w)."
  (interactive)
  (save-buffer))

(defun q ()
  "Kill current buffer (vim :q)."
  (interactive)
  (kill-current-buffer))

(defun wq ()
  "Save current buffer and kill it (vim :wq)."
  (interactive)
  (save-buffer)
  (kill-current-buffer))

(map! :nv ":" (cmd! (call-interactively (lookup-key (current-global-map) (kbd "M-x")))))

;; macOS-style shortcuts (Command = `s-` on the NS/GUI build).
(map! :map global-map
      "s-s" #'save-buffer
      "s-x" (if (fboundp 'ns-cut-including-secondary)
                #'ns-cut-including-secondary
              (cmd! (if (use-region-p)
                        (clipboard-kill-region (region-beginning) (region-end))
                      (user-error "Select text to cut"))))
      "s-c" (if (fboundp 'ns-copy-including-secondary)
                #'ns-copy-including-secondary
              (cmd! (if (use-region-p)
                        (clipboard-kill-ring-save (region-beginning) (region-end))
                      (user-error "Select text to copy"))))
      "s-v" (if (fboundp 'ns-paste-secondary)
                #'ns-paste-secondary
              #'clipboard-yank))


;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `with-eval-after-load' block, otherwise Doom's defaults may override your
;; settings. E.g.
;;
;;   (with-eval-after-load 'PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look them up).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.
