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

(add-to-list 'default-frame-alist '(alpha-background . 92))
(set-frame-parameter (selected-frame) 'alpha-background 92)
   (add-to-list 'default-frame-alist
 '(borders-respect-alpha-background . t))
(set-frame-parameter nil 'borders-respect-alpha-background t)

(scroll-bar-mode -1)
(tool-bar-mode -1)
(tooltip-mode -1)
(menu-bar-mode -1)
