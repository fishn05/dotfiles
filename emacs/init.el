;; globals
(global-visual-line-mode 1)
(global-set-key (kbd "<escape>") 'keyboard-escape-quit)
(global-set-key (kbd "C-c c") 'org-capture)
(global-set-key (kbd "C-c a") 'org-agenda)
(global-set-key (kbd "C-c i") 'package-install-selected-packages)
(global-set-key (kbd "C-c r") 'package-autoremove)

(global-set-key (kbd "C-S-h") 'windmove-left)
(global-set-key (kbd "C-S-l") 'windmove-right)
(global-set-key (kbd "C-S-k") 'windmove-up)
(global-set-key (kbd "C-S-j") 'windmove-down)

;; sets
(setq split-height-threshold nil
      split-width-threshold 0
      scroll-margin 12
      scroll-conservatively 101
      scroll-step 1
      auto-save-file-name-transforms
      '((".*" "~/.config/emacs/autosave/" t))
      backup-directory-alist
      '((".*" . "~/.config/emacs/backups/")))

;; Hooks
(add-hook 'before-save-hook 'delete-trailing-whitespace)

;; package.el configuration
(require 'package)
(package-initialize)

;; repositories
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)

;; package priority
(setq package-archives-priorities '(("gnu" . 20)("melpa" . 10)))

;; packages
(defvar packages
  '(consult
    evil
    evil-collection
    flycheck
    marginalia
    olivetti
    orderless
    spacious-padding
    sqlite3
    tao-theme
    vertico))

(defun packages-installed-check ()
  (cl-loop for p in packages
           when (not (package-installed-p p)) do (cl-return nil)
           finally (cl-return t)))

(unless (packages-installed-check)
  (package-refresh-contents)
  (dolist (p packages)
    (unless (package-installed-p p)
      (package-install p))))


(use-package consult
  :bind (("C-x r b" . consult-bookmark)
         ("C-x b" . consult-buffer)))

(use-package evil
  :init
  (setq evil-want-integration t
		evil-want-keybinding nil
		evil-undo-system 'undo-redo)
  :config
  (evil-mode))

(use-package evil-collection
  :after evil
  :config
  (evil-collection-init))

;(use-package flycheck
;  :config
; (global-flycheck-mode t))

(use-package marginalia
  :init
  (marginalia-mode))

(use-package orderless
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles partial-completion))))
  (completion-pcm-leading-wildcard t)) ;; Emacs 31: partial-completion behaves like substring

(use-package org
  :hook ((org-mode . org-indent-mode)
         (org-mode . olivetti-mode))
  :config
  (add-to-list 'auto-mode-alist '("\\.org\\'" . org-mode))
  (dolist (face '(org-drawer org-special-keyword org-property-value))
    (set-face-attribute face nil :family "Iosevka Nerd Font" :height 200))

  (setq org-capture-templates
        '(("i" "inbox" entry (file "~/org/inbox.org") "* %? \n%U\n")
	      ("j" "journal" entry (file+olp+datetree "~/org/journal.org") "* %<%H:%M> %?\n%i\n")))

  (setq org-agenda-files '("~/org")
        org-agenda-window-setup 'current-window
        org-return-follows-link t
        org-hide-emphasis-markers t
        org-tags-column 0
        org-log-done 'time)

  (setq org-todo-keywords
        '((sequence "TODO(t)" "NEXT(n)" "STRT(s)" "WAIT(w)" "|" "DONE(d)" "CANX(c)")))

  (setopt org-tag-alist
          '((:startgroup)
			("!Handson" . ?o)
			(:grouptags)
			("write" . ?w) ("code" . ?c) ("mail" . ?@)
			(:endgroup)

			(:startgroup)
			("_Handsoff" . ?f)
			(:grouptags)
			("read" . ?r) ("watch" . ?W) ("listen" . ?l)
			(:endgroup)))

  (setopt org-agenda-custom-commands
   		  '(;; Archive tasks
   			("#" "To archive" todo "DONE|CANX")

   			;; Review weekly tasks
   			("w" "Week tasks" agenda "Scheduled tasks for this week"
   			 ((org-deadline-warning-days 0)
   			  ;; (org-agenda-category-filter-preset '("-RDV")) ; RDV for Rendez-vous
   			  (org-agenda-use-time-grid nil)))

   			;; Review started and next tasks
   			("s" "STRT/NEXT" tags-todo "TODO={STRT\\|NEXT}")

   			;; Review other non-scheduled/deadlined to-do tasks
   			(";" "TODO" tags-todo "TODO={TODO}+DEADLINE=\"\"+SCHEDULED=\"\"")

   			;; Review other non-scheduled/deadlined pending tasks
   			(":" "WAIT" tags-todo "TODO={WAIT}+DEADLINE=\"\"+SCHEDULED=\"\"")

   			;; Review upcoming deadlines for the next 60 days
   			("!" "Deadlines all" agenda "Past/upcoming deadlines"
   			 ((org-agenda-span 1)
   			  (org-deadline-warning-days 60)
   			  (org-agenda-entry-types '(:deadline))))))

  (setopt org-agenda-sorting-strategy
		  '((agenda time-up deadline-up scheduled-up todo-state-up priority-down)
			(todo todo-state-up priority-down deadline-up)
			(tags todo-state-up priority-down deadline-up)
			(search todo-state-up priority-down deadline-up)))

  (setq org-todo-keyword-faces
	    '(("STRT" . (:foreground "#80a0ff" :weight bold))
	      ("TODO" . (:foreground "#ff5d5d" :weight bold))
	      ("NEXT" . (:foreground "#79dac8" :weight bold))
	      ("WAIT" . (:foreground "#cf87e8" :weight bold))
	      ("DONE" . (:foreground "#8cc85f" :weight bold))
	      ("CANX" . (:foreground "#ff5189" :weight bold))))

  (custom-theme-set-faces
   'user
   `(org-level-8 ((t (:foreground "#949494"))))
   `(org-level-7 ((t (:foreground "#85dc85"))))
   `(org-level-6 ((t (:foreground "#c6c6c6"))))
   `(org-level-5 ((t (:foreground "#ae81ff"))))
   `(org-level-4 ((t (:foreground "#e4e4e4"))))
   `(org-level-3 ((t (:foreground "#74b2ff"))))
   `(org-level-2 ((t (:foreground "#eeeeee"))))
   `(org-level-1 ((t (:foreground "#ff5189"))))
   `(org-document-title ((t (:height 1.2 :underline))))))

(use-package spacious-padding
  :init
  :config
  (setq spacious-padding-widths
        '( :internal-border-width 30
           :header-line-width 16
           :mode-line-width 6
           :custom-button-width 3
           :tab-width 4
           :right-divider-width 4
           :scroll-bar-width 0
           :fringe-width 0
           ))
  (spacious-padding-mode))

(use-package tao-theme
  :config
  (load-theme 'tao-yin t)

  (custom-set-faces
   `(fringe ((t (:background nil)))))
  (set-background-color "#080808")
  (set-foreground-color "#bdbdbd")
  (set-face-foreground 'font-lock-comment-face "#3A3A3A")
  (set-face-foreground 'font-lock-comment-delimiter-face "#3A3A3A"))

(use-package vertico
  :init
  (vertico-mode))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages nil))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(fringe ((t (:background nil))))
 '(org-document-title ((t (:height 1.2 :underline))))
 '(org-level-1 ((t (:foreground "#ff5189"))))
 '(org-level-2 ((t (:foreground "#eeeeee"))))
 '(org-level-3 ((t (:foreground "#74b2ff"))))
 '(org-level-4 ((t (:foreground "#e4e4e4"))))
 '(org-level-5 ((t (:foreground "#ae81ff"))))
 '(org-level-6 ((t (:foreground "#c6c6c6"))))
 '(org-level-7 ((t (:foreground "#85dc85"))))
 '(org-level-8 ((t (:foreground "#949494")))))
