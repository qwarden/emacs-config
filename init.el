(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/"))

(tool-bar-mode 0)
(scroll-bar-mode 0)
(global-display-line-numbers-mode 1)

(global-set-key (kbd "C-c d") 'duplicate-line)
(global-set-key (kbd "C-c w") 'whitespace-cleanup)

(add-to-list 'default-frame-alist '(font . "Iosevka-15"))
(add-to-list 'default-frame-alist '(fullscreen . maximized))

(use-package counsel
  :ensure
  :config
  (ivy-mode 1)
  (counsel-mode 1)
  :bind ("C-s" .'swiper-isearch))

(use-package ivy-prescient
  :ensure
  :after counsel
  :config
  (ivy-prescient-mode 1)
  (prescient-persist-mode 1))

(use-package multiple-cursors
  :ensure
  :bind (("C-S-c C-S-c" . 'mc/edit-lines)
	 ("C->" . 'mc/mark-next-like-this)
	 ("C-<" .  'mc/mark-previous-like-this)
	 ("C-c C-<" . 'mc/mark-all-like-this)
	 ("C-," . 'mc/skip-to-next-like-this)
	 ("C-." . 'mc/skip-to-previous-like-this)))

(use-package gruber-darker-theme
  :ensure)

(use-package haskell-mode
  :ensure
)


(setq custom-file "~/.emacs.d/custom.el")
(load-file custom-file)
