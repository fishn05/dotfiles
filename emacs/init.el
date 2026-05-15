;; globals
(global-set-key (kbd "<escape>") 'keyboard-escape-quit)
(global-set-key (kbd "C-c c") 'org-capture)
(global-set-key (kbd "C-c a") 'org-agenda)
(global-visual-line-mode 1)

(global-set-key (kbd "C-S-h") 'windmove-left)
(global-set-key (kbd "C-S-l") 'windmove-right)
(global-set-key (kbd "C-S-k") 'windmove-up)
(global-set-key (kbd "C-S-j") 'windmove-down)

;; sets
(setq split-height-threshold nil
      split-width-threshold 0)

;; hooks
(add-hook 'before-save-hook 'delete-trailing-whitespace)

;; package
(require 'package)
(package-initialize)

(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(setq package-archives-priorities '(("gnu" . 20)("melpa" . 10)))

;; manage installed packages (defaults not included)
(setq package-selected-packages
    '(use-package
      autex
      consult
      dvipng
      evil
      evil-collection
      marginalia
      olivetti
      orderless
      org-roam
      org-roam-ui
      pdf-tools
      spacious-padding
      sqlite3
      tao-theme
      vertico))

;; TODO automate:
;; install packages with (package-install-selected-packages)
;; remove packages with (package-autoremove)

(eval-when-compile
    (require 'use-package))

;; very bare bones, change later
(use-package consult
    :bind (("C-x r b" . consult-bookmark)
           ("C-x b" . consult-buffer)))

(use-package evil
    :init
    (setq evil-want-integration t)
    (setq evil-want-keybinding nil)
    :config
    (evil-mode))

(use-package evil-collection
    :after evil
    :config
    (evil-collection-init))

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
          '(("f" "Fleeting" entry (file "~/org/inbox.org") "* %? :fleeting:\n%U\n")
            ("t" "Task" entry (file "~/org/tasks.org") "* TODO %?")))

    (setq org-agenda-files '("~/org")
          org-agenda-span 'day
          org-agenda-window-setup 'current-window
          org-agenda-skip-deadline-prewarning-if-scheduled 'pre-scheduled
          org-return-follows-link t
          org-hide-emphasis-markers t
          org-tags-column 0
          org-log-done 'time
          org-startup-with-latex-preview t
          org-format-latex-options (plist-put org-format-latex-options :scale 2.0)
          preview-latex-default-process 'dvisvgm)

    (setq org-todo-keywords
          '((sequence "TODO(t)" "BACK(b)" "NEXT(n)" "PROG(p)" "INTR(i)" "DONE(d)")))

    (setq org-tag-alist
          '(("academic" . ?a) ("hobby" . ?h) ("personal" . ?p)))

    (setq org-todo-keyword-faces
	    '(("BACK" . (:foreground "#f5d98b" :weight bold))
          ("TODO" . (:foreground "#ff5d5d" :weight bold))
          ("NEXT" . (:foreground "#79dac8" :weight bold))
          ("PROG" . (:foreground "#80a0ff" :weight bold))
          ("INTR" . (:foreground "#cf87e8" :weight bold))
          ("DONE" . (:foreground "#8cc85f" :weight bold))))

    (setq org-agenda-custom-commands
          '(("n" "Agenda / INTR / PROG / NEXT"
             ((agenda "" nil)
             (todo "INTR" nil)
             (todo "PROG" nil)
             (todo "NEXT" nil)) nil)))

    (custom-theme-set-faces
    'user
    `(org-level-8 ((t (:foreground "#fefefe"))))
    `(org-level-7 ((t (:foreground "#ffa3a3"))))
    `(org-level-6 ((t (:foreground "#9ebc9f"))))
    `(org-level-5 ((t (:foreground "#f7ca88"))))
    `(org-level-4 ((t (:foreground "#c493b0"))))
    `(org-level-3 ((t (:foreground "#a8aec1"))))
    `(org-level-2 ((t (:foreground "#9ebc9f"))))
    `(org-level-1 ((t (:foreground "#ced9d9"))))
    `(org-document-title ((t (:height 1.2 :underline))))))

(use-package org-roam
    :custom
    (org-roam-directory "~/org/roam")
    (org-roam-dailies-directory "~/org/journal")
    :bind (("C-c n l" . org-roam-buffer-toggle)
           ("C-c n f" . org-roam-node-find)
           ("C-c n i" . org-roam-node-insert))
    :bind-keymap ("C-c j" . org-roam-dailies-map)
    :config
    (require 'org-roam-dailies)
    (setq org-roam-dailies-capture-templates
          '(("d", "default" entry "* %<%I:%M %p>: %?"
             :if-new (file+head "%<%Y-%m-%d>.org" "#+title: %<%Y-%m-%d>\n"))))
    (org-roam-db-autosync-mode))

(use-package pdf-tools
    :hook ((pdf-view-mode-hook . (lambda () (display-line-numbers-mode -1))))
    :mode "\\.pdf\\'"
    :bind (:map pdf-view-mode-map
                ("j" . pdf-view-next-line-or-next-page)
                ("k" . pdf-view-previous-line-or-previous-page)
                ("C-=" . pdf-view-englarge)
                ("C--" . pdf-view-shrink))
    :init (pdf-loader-install)
    :config (add-to-list 'revert-without-query ".pdf"))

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
    (set-background-color "#101010")
    (set-foreground-color "#cccccc")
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
 '(package-selected-packages
   '(auctex consult evil-collection marginalia olivetti orderless
	    org-roam-ui pdf-tools spacious-padding sqlite3 tao-theme
	    vertico)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(fringe ((t (:background nil))))
 '(org-document-title ((t (:height 1.2 :underline))))
 '(org-level-1 ((t (:foreground "#ced9d9"))))
 '(org-level-2 ((t (:foreground "#9ebc9f"))))
 '(org-level-3 ((t (:foreground "#a8aec1"))))
 '(org-level-4 ((t (:foreground "#c493b0"))))
 '(org-level-5 ((t (:foreground "#f7ca88"))))
 '(org-level-6 ((t (:foreground "#9ebc9f"))))
 '(org-level-7 ((t (:foreground "#ffa3a3"))))
 '(org-level-8 ((t (:foreground "#fefefe")))))
