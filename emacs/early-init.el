;; -*- lexical-binding: t; -*-
(set-face-attribute 'default nil :family "Iosevka Nerd Font" :height 200)
(set-frame-font "Iosevka Nerd Font 21" nil t)

(setq-default mode-line-format nil)

(setq package-enable-at-startup nil
      inhibit-startup-message t
      visible-bell nil
      ring-bell-function 'ignore)

(add-to-list 'default-frame-alist '(height . 30))
(add-to-list 'default-frame-alist '(width . 100))
(add-to-list 'default-frame-alist '(undecorated . t))

(set-frame-parameter (selected-frame) 'alpha '(90 . 90))
(add-to-list 'default-frame-alist '(alpha . (90 . 90)))

(scroll-bar-mode -1)
(tool-bar-mode -1)
(tooltip-mode -1)
(menu-bar-mode -1)
