; -*- lexical-binding: t; -*-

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
    auctex
    evil
    evil-collection
    flycheck
    marginalia
    olivetti
    orderless
    org-roam
    magit
    pdf-tools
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

(use-package appt
  :after org
  :config
  (appt-activate t)
  (setq appt-display-interval 1
        appt-message-warning-time 15
        appt-display-mode-line t
        appt-display-format 'window)

  (org-agenda-to-appt)
  (add-hook 'org-agenda-finalize-hook #'org-agenda-to-appt)
  (run-at-time nil 3600 #'org-agenda-to-appt)

  (defun my/appt-notify (min-to-app new-time msg)
    (when (member min-to-app '("15" "1"))
      (if (equal min-to-app "1")
          (call-process "notify-send" nil 0 nil
			"-u" "critical" "-t" "0"
			"⏰ Starting now!" msg)
	(call-process "notify-send" nil 0 nil
                      "-u" "normal"
                      (format "Org: due in %s min" min-to-app) msg))))
  (setq appt-disp-window-function #'my/appt-notify))

(use-package consult
  :bind (("C-x r b" . consult-bookmark)
         ("C-x b" . consult-buffer)))

; (use-package evil
;   :init
;   (setq evil-want-integration t
; 	evil-want-keybinding nil
; 	evil-undo-system 'undo-redo
; 	evil-want-C-u-scroll t)
;   :config
;   (define-key evil-normal-state-map (kbd "C-M-u") #'universal-argument)
;   (evil-mode))
;
; (use-package evil-collection
;   :after evil
;   :config
;   (evil-collection-init))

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

  (setq org-capture-templates
        '(("i" "inbox" entry (file "~/org/inbox.org") "* %? \n%U\n")
	  ("j" "journal" entry (file+olp+datetree "~/org/journal.org") "* %<%H:%M> %?\n%i\n")))

  (setq org-agenda-files '("~/org")
        org-agenda-window-setup 'current-window
        org-return-follows-link t
        org-hide-emphasis-markers t
        org-tags-column 0
	org-scheduled-past-days 0
	org-deadline-warning-days 0
	org-deadline-past-days 0
        org-log-done 'time)

  (setq org-todo-keywords
        '((sequence "TODO(t)" "NEXT(n)" "PROG(p)" "WAIT(w)" "EVENT(e)" "|" "DONE(d)" "CANX(c)")))

  (setopt org-tag-alist
          '(("event" . ?e)
	    ("important" . ?i)))

  (setopt org-tags-exclude-from-inheritance '("event"))

					; (setopt org-tag-alist
					;         '((:startgroup)
					; 	("!Handson" . ?o)
					; 	(:grouptags)
					; 	("write" . ?w) ("code" . ?c) ("mail" . ?@)
					; 	(:endgroup)
					;
					; 	(:startgroup)
					; 	("_Handsoff" . ?f)
					; 	(:grouptags)
					; 	("read" . ?r) ("watch" . ?W) ("listen" . ?l)
					; 	(:endgroup)))

  (setopt org-agenda-custom-commands
   	  '(;; Archive tasks
   	    ("#" "To archive" todo "DONE|CANX")

   	    ;; Review weekly tasks
   	    ("w" "Week tasks" agenda "Scheduled tasks for this week"
   	     ((org-deadline-warning-days 0)
   	      ;; (org-agenda-category-filter-preset '("-RDV")) ; RDV for Rendez-vous
   	      (org-agenda-use-time-grid nil)))

   	    ;; Review in progress and next tasks
   	    ("p" "PROG/NEXT" tags-todo "TODO={PROG\\|NEXT}")

   	    ;; Check upcoming events
   	    ("e" "EVENTS" tags-todo "EVENT")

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
      `(("PROG"  . (:foreground "#80a0ff" :weight bold :family ,(face-attribute 'default :family)))
        ("TODO"  . (:foreground "#ff5d5d" :weight bold :family ,(face-attribute 'default :family)))
        ("NEXT"  . (:foreground "#79dac8" :weight bold :family ,(face-attribute 'default :family)))
        ("WAIT"  . (:foreground "#cf87e8" :weight bold :family ,(face-attribute 'default :family)))
        ("EVENT" . (:foreground "#36c692" :weight bold :family ,(face-attribute 'default :family)))
        ("DONE"  . (:foreground "#8cc85f" :weight bold :family ,(face-attribute 'default :family)))
        ("CANX"  . (:foreground "#ff5189" :weight bold :family ,(face-attribute 'default :family)))))

  (custom-theme-set-faces
   'user
   `(org-document-title ((t (:height 1.2 :underline))))))

(use-package org-roam
  :custom
  (org-roam-directory "~/org/roam")
  :bind (("C-c n l" . org-roam-buffer-toggle)
         ("C-c n f" . org-roam-node-find)
         ("C-c n i" . org-roam-node-insert))
  :config
  (org-roam-db-autosync-mode))

(use-package magit
  :bind (("C-x g" . magit)))

(use-package pdf-tools
  :ensure t
  :config
  (pdf-tools-install))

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

(use-package modus-vague
  :vc (:url "https://github.com/paniash/modus-vague"
       :rev :newest
       :branch "main")
  :config
  (modus-themes-load-theme 'modus-vague))

(use-package tex
  :ensure auctex
  :defer t
  :hook (TeX-after-compilation-finished-functions . TeX-revert-document-buffer)
  :config
  (setq TeX-auto-save t
	TeX-parse-self t
	TeX-PDF-mode t
	TeX-view-program-selection '((output-pdf "PDF Tools"))
	TeX-view-program-list '(("PDF Tools" TeX-pdf-tools-sync-view))
	native-comp-async-report-warnings-errors 'silent)
  (setq-default TeX-master nil))

(use-package vertico
  :init
  (vertico-mode))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages nil)
 '(package-vc-selected-packages
   '((modus-vague :url "https://github.com/paniash/modus-vague" :branch
		  "main"))))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(org-document-title ((t (:height 1.2 :underline)))))
