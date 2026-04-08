;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
(setq user-full-name "Xufeng Zhao"
      user-mail-address "xfz.zhao@gmail.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-unicode-font' -- for unicode glyphs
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
(setq doom-theme 'doom-solarized-dark)

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
;; (setq display-line-numbers-type t)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!


;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `after!' block, otherwise Doom's defaults may override your settings. E.g.
;;
;;   (after! PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look up their documentation).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `use-package!' for configuring packages
;; - `after!' for running code after a package has loaded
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
;;


;; For chinese font
(when IS-MAC
  (setq mac-right-option-modifier 'meta)
  (when (display-graphic-p)
    (defun set-font (english chinese english-size chinese-size)
      (set-face-attribute 'default nil :font
                          (format   "%s:pixelsize=%d"  english english-size))
      (dolist (charset '(kana han symbol cjk-misc bopomofo))
        (set-fontset-font (frame-parameter nil 'font) charset
                          (font-spec :family chinese :size chinese-size))))
    (set-font "Fira Code" "STHeiTi" 16 20)
    ))
(setq initial-frame-alist '((top . 80) (left . 80) (width . 100) (height . 90)))
;; (beacon-mode)
(setq beacon-color "light sea green")
;; see https://github.com/doomemacs/doomemacs/issues/451
(setq doom-neotree-enable-variable-pitch nil)
(nyan-mode)
(parrot-mode)


(map!
 "C-s" doom-leader-search-map
 "C-s C-s" #'+default/search-buffer
 )
(map!
 "C-c j d" #'org-journal-new-date-entry
 "C-c j n" #'org-journal-next-entry
 "C-c j p" #'org-journal-previous-entry
 "C-c j j" #'org-journal-open-current-journal-file
 "C-c j s" #'org-journal-search
 "C-c j v" #'org-journal-schedule-view
 :map org-journal-mode-map
 "C-c C-s" #'org-schedule
 "C-c C-f" #'org-forward-heading-same-level
 "C-c C-b" #'org-backward-heading-same-level
 "C-c C-j" #'org-goto
 )

(map!
 :nvm "C-b" #'consult-buffer
 :nvm "C-f" #'projectile-find-file
 :nvm "<SPC>" #'+default/search-buffer ;; disable <spc> <spc> for searching projectile files
 :nvm "C-c c" #'org-capture
 :nvm "C-c a" #'org-agenda
 :nvm "C-w C-c" #'+workspace/close-window-or-workspace
 :nim "s-`" #'+workspace/other
 :nvm "C-;" #'evilnc-comment-or-uncomment-lines
 )

(map!
 ;; :map org-agenda-mode-map
 "s-1" #'+workspace/switch-to-0
 "s-2" #'+workspace/switch-to-1
 "s-3" #'+workspace/switch-to-2
 "s-4" #'+workspace/switch-to-3
 "s-5" #'+workspace/switch-to-4
 "s-." #'+workspace/switch-to
 "s-r" #'+workspace/rename
 )

(map! :map org-agenda-mode-map
      "s-s" #'org-save-all-org-buffers
      :nm "H" #'evil-window-top
      :nm "M" #'evil-window-middle
      :nm "L" #'evil-window-bottom
      )


;; C-h to delete back
(keyboard-translate ?\C-h ?\C-?)
(map!
 :nvm "C-w <DEL>" #'evil-window-left
 :nvm "C-w C-?" #'evil-window-left
 )


(setq-default TeX-master nil)


(after! org
  (setq org-ellipsis "⌄")
  (setq org-startup-folded 'overview)
  (add-to-list 'org-modules 'org-habit)
  (setq org-habit-following-days 5
        org-habit-preceding-days 7
        org-habit-show-habits t
        org-habit-graph-column t
        )
  )

;; ;;;;;;  org-mode ;;;;;;;
;; ;;;;;;
(after! (:or org-pomodoro org org-agenda org-journal org-modern org-wild-notifier)
  ;; ~brew install terminal-notifier~ first
  (setq org-wild-notifier-keyword-whitelist '("TODO" "DOING")
        org-wild-notifier-alert-time '(1)
        org-wild-notifier-mode t
        ;; see https://github.com/jwiegley/alert#builtin-alert-styles
        alert-default-style 'notifier   ;; for macos; not available when "appIcon" is specified, so comment it out (in 'alert file's function).
        ;; alert-notifier-command "/usr/local/bin/terminal-notifier"
        ;; terminal-notifier -message test -execute "open -a Emacs"
        )
  ;; redefine alert function because when =appIcon= is specified, it won't work on my macos
  (defun alert-notifier-notify (info)
    (if alert-notifier-command
        (let ((args
               (list "-title"   (alert-encode-string (plist-get info :title))
                     "-sound" "t"
                     "-execute" "open -a Emacs"
                     ;; "-appIcon" (or (plist-get info :icon) alert-notifier-default-icon)
                     "-message" (alert-encode-string (plist-get info :message)))))
          (apply #'call-process alert-notifier-command nil nil nil args))
      (alert-message-notify info)))
  ;; for testing
  ;; (alert "This is an alert")
  )

(after! (:or org-pomodoro org org-agenda)
  (setq
   ;; use full path!!
   org-pomodoro-start-sound "~/.config/doom/sounds/bass-drop.mp3"
   org-pomodoro-finished-sound "~/.config/doom/sounds/lexfridman_opening_part1.m4a"
   org-pomodoro-short-break-sound "~/.config/doom/sounds/lexfridman_opening_part2.m4a"
   org-pomodoro-long-break-sound "~/.config/doom/sounds/lexfridman_opening.m4a"
   org-pomodoro-killed-sound "~/.config/doom/sounds/waterdrop.mp3"
   org-pomodoro-start-sound-p t
   org-pomodoro-short-break-sound-p t
   org-pomodoro-long-break-sound-p t
   org-pomodoro-finished-sound-p t
   org-pomodoro-killed-sound-p t
   ;; org-pomodoro-ticking-sound-p t
   ;; org-pomodoro-ticking-frequency 5
   ;; org-pomodoro-ticking-sound "~/.doom.d/waterdrop.mp3"
   )
  ;; https://github.com/marcinkoziej/org-pomodoro/issues/89
  (defun my/org-pomodoro-restart ()
    (interactive)
    (when (y-or-n-p "Start a new pomodoro?")
      (save-window-excursion
        (org-clock-goto)
        (org-pomodoro))))
  (add-hook 'org-pomodoro-break-finished-hook 'my/org-pomodoro-restart)
  )

(after! (:or org-pomodoro org org-agenda org-journal)
  (setq org-journal-dir (concat org-directory "journals/")
        org-journal-file-format  "%Y-%m-%d.org"
        org-journal-enable-agenda-integration t
        org-journal-date-format nil
        )
  )


;;;;; org-agenda ;;;;;;;
(after! (:or org-pomodoro org org-agenda org-journal org-modern)
  ;; (setq org-logseq-dir "~/Cloud/Notes/Logseq/pages")
  (setq org-logseq-dir "~/Cloud/Notes/Logseq/pages")
  (setq
   org-hide-emphasis-markers t
   org-pretty-entities t
   ;; org-ellipsis "…"
   ;; org-modern-priority `((?A . ,(propertize "🔴" 'face 'error))
   ;;                       (?B . ,(propertize "🟠" 'face 'warning))
   ;;                       (?C . ,(propertize "🟢" 'face 'sucess))
   ;;                       (?D . ,(propertize "⚪" 'face 'sucess)))
   org-modern-priority `((?A . ,(propertize "●" 'face 'error))
                         (?B . ,(propertize "●" 'face 'warning))
                         (?C . ,(propertize "●" 'face 'sucess))
                         ;; https://www.gnu.org/software/emacs/manual/html_node/elisp/Basic-Faces.html for faces
                         ;; https://www.compart.com/en/unicode/U+25CF for unicode
                         (?D . ,(propertize "●" 'face 'shadow))
                         )
   org-modern-todo-faces
   (quote
    (("LOOP" :background "DodgerBlue4" :foreground "gray97")
     ("DOING" :background "medium sea green" :foreground "gray97")
     ("WAITING" :background "orange" :foreground "gray97")
     ("TODO" :background "DodgerBlue3" :foreground "gray97")
     ("PROJ" :background "hot pink" :foreground "gray97")
     ("DONE" :background "dark green" :foreground "gray70")
     ("CANCELLED" :background "salmon4" :foreground "gray70")
     ("HOLD" :background "SlateBlue3" :foreground "gray97")
     )))
  )


(after! (:or org-pomodoro org org-agenda org-journal org-modern)
  (setq
   org-agenda-block-separator ?─
   org-directory "~/Cloud/Notes/Logseq/"
   org-agenda-current-time-string "⭠ ⏳ ───────────────────────────────────"
   org-agenda-start-day "-1d"
   org-agenda-tags-column -200
   org-agenda-span 3
   org-agenda-start-with-log-mode nil ;; display clocked time, "zl" to open/close
   org-agenda-show-inherited-tags t
   org-agenda-sorting-strategy '((agenda time-up deadline-up scheduled-up priority-down)
                                 (todo priority-down category-keep)
                                 (tags priority-down category-keep)
                                 (search category-keep))
   ;; see https://orgmode.org/manual/Effort-Estimates.html
   org-agenda-columns-add-appointments-to-effort-sum t
   org-agenda-show-all-dates t
   org-agenda-include-diary t
   diary-file "~/.config/doom/diary")

  (setq org-todo-keywords '((sequence "TODO(t)" "PROJ(p)" "DOING(n)" "LOOP(l)" "WAITING(w@/!)"
                             "HOLD(h@/!)" "|" "DONE(d)" "CANCELLED(c@)")
                            (sequence "[ ](T)" "[-](S)" "[?](W)" "|" "[X](D)")
                            (sequence "|" "OKAY(o)" "YES(y)" "NO(n)")
                            (sequence "BUG(B)" "KNOWNCAUSE(K)" "|" "FIXED(F)")
                            ))

  (setq org-agenda-files  (list (concat org-directory "pages/Work.org")
                                (concat org-directory "pages/Life.org")
                                ;; (concat org-directory "pages/Feeds.org")
                                ;; (concat org-directory "pages/Books.org")
                                (concat org-directory "pages/2023.org")
                                ))
  (setq org-agenda-files (append org-agenda-files
                                 (directory-files-recursively (concat org-directory "journals/")
                                                              "^2023-[0][12345]-.*.org$")
                                 ;; (directory-files-recursively (concat org-directory "pages/") "^Projects.*.org$")
                                 ;; (directory-files-recursively (concat org-directory "pages/") "^Researches.*.org$")
                                 (directory-files-recursively (concat org-directory "pages/") "^WTM.*.org$")
                                 ;; (directory-files-recursively (concat org-directory "projects/") ".*.org$")
                                 ;; (directory-files-recursively (concat org-directory "pages/Tags/") ".*.org$")
                                 )
        org-agenda-text-search-extra-files '(agenda-archives)
        org-agenda-archives-mode t
        org-archive-location (concat org-directory "pages/2023.org::datetree/")
        )

  (defun my/org-has-children ()
    (if (save-excursion (org-goto-first-child)) "▶ " " ")
    )

  (setq org-agenda-custom-commands
        '(
          ("a" "Agenda"
           ((agenda ""
                    ((org-deadline-warning-days 7)
                     ;; (org-agenda-prefix-format "%i%-6c [%-5e] %?-13t%s %-2:(my/org-has-children)")
                     (org-agenda-prefix-format "[%-5e] %?-13t%s %-2:(my/org-has-children)")
                     (org-tags-match-list-sublevels t)
                     ;; see https://github.com/minad/org-modern/issues/26#issuecomment-1065279716
                     (org-todo-keywords-for-agenda '((sequence "TODO(t)" "PROJ(p)" "DOING(n)" "LOOP(l)" "WAITING(w@/!)"
                                                      "HOLD(h@/!)" "|" "DONE(d)" "CANCELLED(c@)")
                                                     (sequence "[ ](T)" "[-](S)" "[?](W)" "|" "[X](D)")
                                                     (sequence "|" "OKAY(o)" "YES(y)" "NO(n)")
                                                     ;; ;; For programming
                                                     (sequence "BUG(B)" "KNOWNCAUSE(K)" "|" "FIXED(F)")
                                                     ))
                     ))))
          ;; https://www.reddit.com/r/emacs/comments/66v3zs/agenda_view_with_random_sorting_of_the_entries/
          ;; ("R" "Randomly Chose from Started tasks"
          ;;  ((todo "DOING|LOG|DOING" (
          ;;                            ;; (org-agenda-skip-function '(org-agenda-skip-entry-if 'deadline))
          ;;                            (org-agenda-prefix-format " %i %-12:c [%-5e] %-2:(my/org-has-children)")
          ;;                            (org-agenda-cmp-user-defined 'random-cmp)
          ;;                            (org-agenda-sorting-strategy '(user-defined-up))
          ;;                            (org-agenda-overriding-header "\nStarted Tasks\n")))))
          ("n" "Next"
           ((todo "DOING|LOG|STRT|NEXT" (
                                         (org-todo-keywords-for-agenda '((sequence "TODO(t)" "PROJ(p)" "DOING(n)" "LOOP(l)" "WAITING(w@/!)"
                                                                          "HOLD(h@/!)" "|" "DONE(d)" "CANCELLED(c@)")
                                                                         (sequence "[ ](T)" "[-](S)" "[?](W)" "|" "[X](D)")
                                                                         (sequence "|" "OKAY(o)" "YES(y)" "NO(n)")
                                                                         ;; ;; For programming
                                                                         (sequence "BUG(B)" "KNOWNCAUSE(K)" "|" "FIXED(F)")
                                                                         ))
                                         ;; (org-agenda-skip-function '(org-agenda-skip-entry-if 'deadline))
                                         ;; (org-agenda-prefix-format "  %i %-12:c [%-5e] %-2:(my/org-has-children)")
                                         (org-agenda-prefix-format " %i %-12:c [%-5e] %b %-2:(my/org-has-children)")
                                         (org-agenda-sorting-strategy '(time-up deadline-up scheduled-up effort-down))
                                         (org-agenda-overriding-header "\nStarted Tasks\n")))))

          ;; to add more filter rules, like done this week
          ("d" "Done tasks"
           ((tags "CLOSED>=\"<today>\""
                  ((org-agenda-overriding-header "\nCompleted today\n")
                   (org-agenda-prefix-format " %i %-12:c [%-5e] %-2:(my/org-has-children)")

                   ))))
          ;; Low-effort next actions
          ("e" tags-todo "+TODO=\"DOING\"+Effort< 20 &+Effort>0"
           (
            (org-todo-keywords-for-agenda '((sequence "TODO(t)" "PROJ(p)" "DOING(n)" "LOOP(l)" "WAITING(w@/!)"
                                             "HOLD(h@/!)" "|" "DONE(d)" "CANCELLED(c@)")
                                            (sequence "[ ](T)" "[-](S)" "[?](W)" "|" "[X](D)")
                                            (sequence "|" "OKAY(o)" "YES(y)" "NO(n)")
                                            ;; ;; For programming
                                            (sequence "BUG(B)" "KNOWNCAUSE(K)" "|" "FIXED(F)")
                                            ))
            (org-agenda-overriding-header "Things cost low efforts")
            (org-agenda-prefix-format " %i %-12:c [%-5e] %-2:(my/org-has-children)")
            (org-agenda-max-todos 20)
            (org-agenda-files org-agenda-files)))

          ("f" "Feeds" ((tags-todo "+Feeds/+TODO|DOING" (;; (org-agenda-skip-function '(org-agenda-skip-entry-if 'deadline))
                                                         (org-todo-keywords-for-agenda '((sequence "TODO(t)" "PROJ(p)" "DOING(n)" "LOOP(l)" "WAITING(w@/!)"
                                                                                          "HOLD(h@/!)" "|" "DONE(d)" "CANCELLED(c@)")
                                                                                         (sequence "[ ](T)" "[-](S)" "[?](W)" "|" "[X](D)")
                                                                                         (sequence "|" "OKAY(o)" "YES(y)" "NO(n)")
                                                                                         ;; ;; For programming
                                                                                         (sequence "BUG(B)" "KNOWNCAUSE(K)" "|" "FIXED(F)")
                                                                                         ))
                                                         (org-agenda-todo-ignore-scheduled 'future)
                                                         (org-agenda-prefix-format " %i %-12:c [%-5e] %-2:(my/org-has-children)")
                                                         (org-agenda-sorting-strategy '(priority-down time-up deadline-up scheduled-up time-up effort-down))
                                                         (org-agenda-overriding-header "Feeds\n")))))

          ("i" "Inbox" tags "+INBOX-ARCHIVE/-DONE" (
                                                    (org-todo-keywords-for-agenda '((sequence "TODO(t)" "PROJ(p)" "DOING(n)" "LOOP(l)" "WAITING(w@/!)"
                                                                                     "HOLD(h@/!)" "|" "DONE(d)" "CANCELLED(c@)")
                                                                                    (sequence "[ ](T)" "[-](S)" "[?](W)" "|" "[X](D)")
                                                                                    (sequence "|" "OKAY(o)" "YES(y)" "NO(n)")
                                                                                    ;; ;; For programming
                                                                                    (sequence "BUG(B)" "KNOWNCAUSE(K)" "|" "FIXED(F)")
                                                                                    ))
                                                    ;; (org-agenda-overriding-header "Inbox items to process:")
                                                    (org-agenda-sorting-strategy '(time-up deadline-up scheduled-up time-up effort-down alpha-up))
                                                    (org-agenda-prefix-format " %i %-12:c [%-5e] %-2:(my/org-has-children)")))
          ("I" "Incubates" ((tags-todo "+Incubates/+TODO|DOING" (;; (org-agenda-skip-function '(org-agenda-skip-entry-if 'deadline))
                                                                 (org-todo-keywords-for-agenda '((sequence "TODO(t)" "PROJ(p)" "DOING(n)" "LOOP(l)" "WAITING(w@/!)"
                                                                                                  "HOLD(h@/!)" "|" "DONE(d)" "CANCELLED(c@)")
                                                                                                 (sequence "[ ](T)" "[-](S)" "[?](W)" "|" "[X](D)")
                                                                                                 (sequence "|" "OKAY(o)" "YES(y)" "NO(n)")
                                                                                                 ;; ;; For programming
                                                                                                 (sequence "BUG(B)" "KNOWNCAUSE(K)" "|" "FIXED(F)")
                                                                                                 ))
                                                                 (org-agenda-todo-ignore-scheduled 'future)
                                                                 (org-agenda-prefix-format " %i %-12:c [%-5e] %-2:(my/org-has-children)")
                                                                 (org-agenda-sorting-strategy '(priority-down time-up deadline-up scheduled-up time-up effort-down))
                                                                 (org-agenda-overriding-header "Incubates\n")))))
          ;; Weekly Review block agenda, copied from
          ;; https://www.reddit.com/r/orgmode/comments/68i2w5/weekly_review_process/
          ("r" . "Weekly Review")
          ("r1" "Get Clear: Collect loose materials and process Inbox"
           tags "+inbox" ((org-agenda-overriding-header "Inbox items to process:")
                          (org-agenda-prefix-format "")))
          ("r2" "Get Current: Review Next Actions\n    Archive completed actions, review for further action steps."
           ((todo "DONE|\[X\]|FIXED|KILL" ((org-agenda-overriding-header "Done/Killed Items (to archive):")
                                           (org-agenda-cmp-user-defined (cmp-date-property "CLOSED"))
                                           (org-agenda-sorting-strategy '(user-defined-up))))
            (tags-todo "-sm/DOING" ((org-agenda-overriding-header "Next Actions:")
                                    (org-agenda-sorting-strategy '(time-up category-up alpha-up))
                                    (org-agenda-skip-function '(org-agenda-skip-entry-if 'scheduled))))
            (tags-todo "-sm/DOING" ((org-agenda-overriding-header "Scheduled Actions:")
                                    (org-agenda-sorting-strategy '(time-up category-up alpha-up))
                                    (org-agenda-skip-function '(org-agenda-skip-entry-if 'notscheduled)))))
           ((org-agenda-prefix-format "%-12:c %-2:(my/org-has-children)")))
          ("r3" "Get Current: Review Previous Calendar"
           ((agenda "" ((org-agenda-start-day (concat "-" (number-to-string (+ 13 (nth 6 (decode-time)))) "d"))
                        (org-agenda-span (+ 14 (nth 6 (decode-time))))
                        (org-agenda-repeating-timestamp-show-all t)
                        (org-agenda-entry-types '(:deadline :timestamp :sexp)) ; show due tasks, meetings
                        (org-agenda-show-log t)
                        (org-agenda-prefix-format "%-12t% s%-2:(my/org-has-children)")))))
          ("t" "TODOs" ((todo "TODO|DOING" (;; (org-agenda-skip-function '(org-agenda-skip-entry-if 'deadline))
                                            (org-todo-keywords-for-agenda '((sequence "TODO(t)" "PROJ(p)" "DOING(n)" "LOOP(l)" "WAITING(w@/!)"
                                                                             "HOLD(h@/!)" "|" "DONE(d)" "CANCELLED(c@)")
                                                                            (sequence "[ ](T)" "[-](S)" "[?](W)" "|" "[X](D)")
                                                                            (sequence "|" "OKAY(o)" "YES(y)" "NO(n)")
                                                                            (sequence "BUG(B)" "KNOWNCAUSE(K)" "|" "FIXED(F)")
                                                                            ))
                                            (org-agenda-overriding-header "TODOs")
                                            (org-agenda-todo-ignore-scheduled 'future)
                                            ;; (org-agenda-todo-ignore-with-date 'future)
                                            ;; (org-agenda-todo-ignore-deadlines 'future)
                                            ;; (org-agenda-prefix-format " %i%?-10c [%-5e] %-2:(my/org-has-children)")
                                            (org-agenda-prefix-format " %i %-12:c [%-5e] %-2:(my/org-has-children)")
                                            (org-agenda-sorting-strategy '(priority-down time-up deadline-up scheduled-up time-up effort-down))
                                            (org-agenda-overriding-header "\nTODOs\n")))))
          ;; "C-c a #" to list "Stuck projects": org-agenda-list-stuck-projects
          ("p" "Projects" ((todo "PROJ" (;; (org-agenda-skip-function '(org-agenda-skip-entry-if 'deadline))
                                         (org-todo-keywords-for-agenda '((sequence "TODO(t)" "PROJ(p)" "DOING(n)" "LOOP(l)" "WAITING(w@/!)"
                                                                          "HOLD(h@/!)" "|" "DONE(d)" "CANCELLED(c@)")
                                                                         (sequence "[ ](T)" "[-](S)" "[?](W)" "|" "[X](D)")
                                                                         (sequence "|" "OKAY(o)" "YES(y)" "NO(n)")
                                                                         ;; ;; For programming
                                                                         (sequence "BUG(B)" "KNOWNCAUSE(K)" "|" "FIXED(F)")
                                                                         ))
                                         ;; (org-agenda-overriding-header "Projects")
                                         (org-agenda-todo-ignore-scheduled 'future)
                                         (org-agenda-prefix-format " %i %-12:c [%-5e] %-2:(my/org-has-children)")
                                         (org-agenda-sorting-strategy '(priority-down time-up deadline-up scheduled-up time-up effort-down))
                                         (org-agenda-overriding-header "\Projects\n")))))
          ("w" "Work" ((tags-todo "+Work/TODO|DOING" (;; (org-agenda-skip-function '(org-agenda-skip-entry-if 'deadline))
                                                      (org-todo-keywords-for-agenda '((sequence "TODO(t)" "PROJ(p)" "DOING(n)" "LOOP(l)" "WAITING(w@/!)"
                                                                                       "HOLD(h@/!)" "|" "DONE(d)" "CANCELLED(c@)")
                                                                                      (sequence "[ ](T)" "[-](S)" "[?](W)" "|" "[X](D)")
                                                                                      (sequence "|" "OKAY(o)" "YES(y)" "NO(n)")
                                                                                      ;; ;; For programming
                                                                                      (sequence "BUG(B)" "KNOWNCAUSE(K)" "|" "FIXED(F)")
                                                                                      ))
                                                      (org-agenda-overriding-header "Work")
                                                      (org-agenda-todo-ignore-scheduled 'future)
                                                      (org-agenda-prefix-format " %i %-12:c [%-5e] %-2:(my/org-has-children)")
                                                      (org-agenda-sorting-strategy '(priority-down time-up deadline-up scheduled-up time-up effort-down))
                                                      (org-agenda-overriding-header "\nWorks\n")))))

          ("l" "Life" ((tags-todo "+Life/TODO|DOING" (;; (org-agenda-skip-function '(org-agenda-skip-entry-if 'deadline))
                                                      (org-todo-keywords-for-agenda '((sequence "TODO(t)" "PROJ(p)" "DOING(n)" "LOOP(l)" "WAITING(w@/!)"
                                                                                       "HOLD(h@/!)" "|" "DONE(d)" "CANCELLED(c@)")
                                                                                      (sequence "[ ](T)" "[-](S)" "[?](W)" "|" "[X](D)")
                                                                                      (sequence "|" "OKAY(o)" "YES(y)" "NO(n)")
                                                                                      ;; ;; For programming
                                                                                      (sequence "BUG(B)" "KNOWNCAUSE(K)" "|" "FIXED(F)")
                                                                                      ))
                                                      (org-agenda-overriding-header "Life")
                                                      (org-agenda-todo-ignore-scheduled 'future)
                                                      (org-agenda-prefix-format " %i %-12:c [%-5e] %-2:(my/org-has-children)")
                                                      (org-agenda-sorting-strategy '(priority-down time-up deadline-up scheduled-up time-up effort-down))
                                                      (org-agenda-overriding-header "\nLife\n")))))

          ("S" "Submissions" ((tags-todo "+Submissions/TODO|DOING" (;; (org-agenda-skip-function '(org-agenda-skip-entry-if 'deadline))
                                                                    (org-todo-keywords-for-agenda '((sequence "TODO(t)" "PROJ(p)" "DOING(n)" "LOOP(l)" "WAITING(w@/!)"
                                                                                                     "HOLD(h@/!)" "|" "DONE(d)" "CANCELLED(c@)")
                                                                                                    (sequence "[ ](T)" "[-](S)" "[?](W)" "|" "[X](D)")
                                                                                                    (sequence "|" "OKAY(o)" "YES(y)" "NO(n)")
                                                                                                    ;; ;; For programming
                                                                                                    (sequence "BUG(B)" "KNOWNCAUSE(K)" "|" "FIXED(F)")
                                                                                                    ))
                                                                    (org-agenda-overriding-header "Possible Submissions")
                                                                    ;; (org-agenda-todo-ignore-scheduled 'future)
                                                                    (org-deadline-warning-days 90)
                                                                    (org-agenda-prefix-format " %i %-12:c [%-5e] %-2:(my/org-has-children)")
                                                                    (org-agenda-sorting-strategy '(priority-down time-up deadline-up scheduled-up time-up effort-down))
                                                                    (org-agenda-overriding-header "\nSubmissions\n")))))

          ("W" "Waiting"
           ((todo "WAITING|WAIT" (
                                  (org-todo-keywords-for-agenda '((sequence "TODO(t)" "PROJ(p)" "DOING(n)" "LOOP(l)" "WAITING(w@/!)"
                                                                   "HOLD(h@/!)" "|" "DONE(d)" "CANCELLED(c@)")
                                                                  (sequence "[ ](T)" "[-](S)" "[?](W)" "|" "[X](D)")
                                                                  (sequence "|" "OKAY(o)" "YES(y)" "NO(n)")
                                                                  ;; ;; For programming
                                                                  (sequence "BUG(B)" "KNOWNCAUSE(K)" "|" "FIXED(F)")
                                                                  ))
                                  ;; (org-agenda-skip-function '(org-agenda-skip-entry-if 'deadline))
                                  (org-agenda-prefix-format " %i %-12:c [%-5e] %-2:(my/org-has-children)")
                                  (org-agenda-sorting-strategy '(time-up deadline-up scheduled-up effort-down))
                                  (org-agenda-overriding-header "\nWaiting Tasks\n")))))

          ("h" "Hold"
           ((todo "HOLD|SOMEDAY" (
                                  (org-todo-keywords-for-agenda '((sequence "TODO(t)" "PROJ(p)" "DOING(n)" "LOOP(l)" "WAITING(w@/!)"
                                                                   "HOLD(h@/!)" "|" "DONE(d)" "CANCELLED(c@)")
                                                                  (sequence "[ ](T)" "[-](S)" "[?](W)" "|" "[X](D)")
                                                                  (sequence "|" "OKAY(o)" "YES(y)" "NO(n)")
                                                                  ;; ;; For programming
                                                                  (sequence "BUG(B)" "KNOWNCAUSE(K)" "|" "FIXED(F)")
                                                                  ))
                                  ;; (org-agenda-skip-function '(org-agenda-skip-entry-if 'deadline))
                                  (org-agenda-prefix-format " %i %-12:c [%-5e] %-2:(my/org-has-children)")
                                  (org-agenda-sorting-strategy '(time-up deadline-up scheduled-up effort-down))
                                  (org-agenda-overriding-header "\nHolding Tasks\n")))))
          ))

  ;; Add open Apple mail link (url) support
  (org-add-link-type "message" 'org-apple-mail-open)
  (defun org-apple-mail-open (url)
    "Visit the Airmail message referenced by URL.
URL should be a vaid Airmail message url retrieved from Airmail with
'Copy Message Link'."
    (shell-command
     ;; Note: org strips "message:" from the link URL
     (concat "open -a '/System/Applications/Mail.app' message:"
             (shell-quote-argument url)
             ))
    )


  (defun get-org-capture-journal ()
    (interactive)
    (expand-file-name (format-time-string "%Y-%m-%d.org") org-journal-dir)
    )


  (setq ;; org-default-notes-file (expand-file-name +org-capture-notes-file org-directory)
   ;; +org-capture-journal-file (expand-file-name +org-capture-journal-file org-directory)
   org-capture-templates `(("i" " Inbox" entry (file ,(get-org-capture-journal))
                            ;; (file ,(expand-file-name "inbox.org" org-files-directory))
                            (file ,(expand-file-name "~/.config/doom/capture-templates/inbox.txt")))
                           ;; ("e" " Email" entry (file ,(expand-file-name (format-time-string "%Y-%m-%d.org") org-roam-dailies-directory))
                           ;;  ;; (file ,(expand-file-name "inbox.org" org-files-directory))
                           ;;  (file ,(expand-file-name "~/.doom.d/capture-templates/email.txt")))
                           ("f" " Feeds" entry (file ,(get-org-capture-journal))
                            ;; (file ,(expand-file-name "inbox.org" org-files-directory))
                            (file ,(expand-file-name "~/.config/doom/capture-templates/feed.txt")))
                           ;; ("m" " Meetings" entry (file ,(expand-file-name (format-time-string "%Y-%m-%d.org") org-roam-dailies-directory))
                           ;;  ;; (file ,(expand-file-name "inbox.org" org-files-directory))
                           ;;  (file ,(expand-file-name "~/.config/doom/capture-templates/meeting.txt")))
                           ;; ("h" " Hugo post" entry
                           ;;  (file+olp "~/Cloud/Notes/Hugo/content-org/posts.org" "blog")
                           ;;  (function org-hugo-new-subtree-post-capture-template))
                           ("R" " Reference" entry (file+olp ,(get-org-capture-journal))
                            (file ,(expand-file-name "~/.config/doom/capture-templates/reference.txt")))
                           ("r" " Review")
                           ("rd" "Daily review" entry (file ,(get-org-capture-journal))
                            (file ,(expand-file-name "~/.config/doom/capture-templates/daily_review.txt")))
                           ("rw" "Weekly review" entry (file ,(get-org-capture-journal))
                            (file ,(expand-file-name "~/.config/doom/capture-templates/weekly_review.txt")))
                           ("rm" "Monthly review" entry (file ,(get-org-capture-journal))
                            (file ,(expand-file-name "~/.config/doom/capture-templates/monthly_review.txt")))
                           ("ra" "Annual review" entry (file ,(get-org-capture-journal))
                            (file ,(expand-file-name "~/.config/doom/capture-templates/annual_review.txt")))
                           ;; ("o" " One for all projects")
                           ;; ("oi" "project inbox" entry  ; {project-root}/todo.org
                           ;;  (file+headline +org-capture-todo-file "Inbox")
                           ;;  "* TODO %?\n%i\n%a" :prepend t)
                           ;; Will use {project-root}/{todo,notes,changelog}.org, unless a
                           ;; {todo,notes,changelog}.org file is found in a parent directory.
                           ;; Uses the basename from `+org-capture-todo-file',
                           ;; `+org-capture-changelog-file' and `+org-capture-notes-file'.
                           ("p" " Projectile todos")
                           ("pi" "Inbox" entry  ; {project-root}/todo.org
                            (file+headline +org-capture-project-todo-file "Inbox")
                            "* TODO %?\n%i\n%a" :prepend t)
                           ("pn" " Notes" entry  ; {project-root}/notes.org
                            (file+headline +org-capture-project-notes-file "Inbox")
                            "* %U %?\n%i\n%a" :prepend t)
                           ("pc" " Changelog" entry  ; {project-root}/changelog.org
                            (file+headline +org-capture-project-changelog-file "Unreleased")
                            "* %U %?\n%i\n%a" :prepend t)
                           ;; ("t" "Personal todo" entry
                           ;;  (file+headline +org-capture-todo-file "Inbox")
                           ;;  "* [ ] %?\n%i\n%a" :prepend t)
                           ;; ("n" "Personal notes" entry
                           ;;  (file+headline +org-capture-notes-file "Inbox")
                           ;;  "* %u %?\n%i\n%a" :prepend t)

                           )
   )

  ;; copied from https://orgmode.org/manual/Breaking-Down-Tasks.html
  (defun org-summary-todo (n-done n-not-done)
    "Switch entry to DONE when all subentries are done, to TODO otherwise."
    (let (org-log-done org-log-states)   ; turn off logging
      (org-todo (if (= n-not-done 0) "DONE" "PROJ"))))
  (add-hook 'org-after-todo-statistics-hook 'org-summary-todo)

  (setq org-tag-alist '(
                        ("Inbox" . ?i)
                        ("Work" . ?w) ("Life" . ?l)
                        ("Philosophy" . ?0)
                        ("Incubates" . ?c)
                        ("Feeds" . ?f)
                        ))

  (setq
   ;; order
   org-enforce-todo-dependencies t
   ;; org-track-ordered-property-with-tag t
   org-agenda-dim-blocked-tasks t
   ;; org-agenda-inhibit-startup t
   org-enforce-todo-checkbox-dependencies t
   ;; set task priority
   org-highest-priority ?A
   org-lowest-priority  ?D
   org-default-priority ?D
   ;; org-log-into-drawer t
   org-log-into-drawer nil
   org-columns-default-format "%25ITEM %TODO %1PRIORITY %SCHEDULED %CLOCKSUM %EFFORT %TAGS"
   org-log-done 'time
   org-refile-targets '((org-agenda-files :maxlevel . 4))
   ;; inhibit startup when preparing agenda buffer
   ;; limit number of days before showing a future deadline
   org-deadline-warning-days 90
   ;; retain ignore options in tags-todo search
   org-agenda-tags-todo-honor-ignore-options t
   org-agenda-skip-deadline-if-done t
   org-agenda-skip-scheduled-if-done t
   org-agenda-skip-timestamp-if-done t

   ;; exclude PROJECT tag from being inherited
   org-tags-exclude-from-inheritance '("proj" "crypt")
   org-hierarchical-todo-statistics nil
   ;; tag search and todo keywords search
   ;; tag is "proj" and todo keywords is not "DONE", or just with todo keyword "PROJ"
   ;; Refered to https://www.gnu.org/software/emacs/manual/html_node/org/Matching-tags-and-properties.html
   org-stuck-projects '("TODO=\"PROJ\"|proj/-DONE" ("DOING" "WAITING" "HOLD") nil nil)
   )

  (setq org-agenda-prefix-format '((agenda . " %i%-12:c%-5e%?-12t% s")
                                   (todo . " %i%-6:c %-5e%b")
                                   (tags . " %i%-6:c%b")
                                   (search . " %i%-6:c%b")))

  ;;日出而作, 日落而息
  ;; https://zhuanlan.zhihu.com/p/111847632
  (setq calendar-latitude 53.5488
        calendar-longitude 9.9872)
  (defun diary-sunrise ()
    (let ((dss (diary-sunrise-sunset)))
      (with-temp-buffer
        (insert dss)
        (goto-char (point-min))
        (while (re-search-forward " ([^)]*)" nil t)
          (replace-match "" nil nil))
        (goto-char (point-min))
        (search-forward ",")
        (buffer-substring (point-min) (match-beginning 0)))))

  (defun diary-sunset ()
    (let ((dss (diary-sunrise-sunset))
          start end)
      (with-temp-buffer
        (insert dss)
        (goto-char (point-min))
        (while (re-search-forward " ([^)]*)" nil t)
          (replace-match "" nil nil))
        (goto-char (point-min))
        (search-forward ", ")
        (setq start (match-end 0))
        (search-forward " at")
        (setq end (match-beginning 0))
        (goto-char start)
        (capitalize-word 1)
        (buffer-substring start end))))
  )


(after! filetags
  (setq filetags-enforce-controlled-vocabulary nil)
  (setq filetags-controlled-vocabulary '(
                                         ;; materials
                                         ("References")
                                         ("Websites" "Papers")
                                         ("Feeds")

                                         ;; others
                                         ("Emacs")
                                         ("Tools")

                                         ;; learnings / languages
                                         ("German")
                                         ("English")
                                         ("Chinese")

                                         ;; machine learning
                                         ("Architectures")
                                         ("Mathematics")
                                         ))
  )


(setq auth-sources '("~/.authinfo.gpg" "~/.authinfo" "~/.netrc"))
(setq epg-gpg-program "/usr/bin/gpg")
(global-org-modern-mode)
