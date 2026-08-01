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

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type t)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
(setq org-directory "~/org/")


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



;; (setq doom-font (font-spec :family "Iosevka Custom" :size 18 :weight 'semi-bold))
     ;; doom-variable-pitch-font (font-spec :family "Recursive" :size 16))


(setq doom-font (font-spec :family "JetBrains Mono Freeze" :size 18 :weight 'semi-bold :dpi 300))
;; ;;      doom-variable-pitch-font (font-spec :family "Recursive" :size 16))

;; (setq doom-theme 'gruber-darker)
;; (setq doom-theme 'gruber-darker-plusplus)
(setq doom-theme 'catppuccin)

;; (setq doom-font (font-spec :family "Iosevka Custom" :size 16 :weight 'semi-light)
;;      doom-variable-pitch-font (font-spec :family "Recursive" :size 16))


(after! eglot :config (set-eglot-client! 'c++-mode '( "clangd" "--background-index" "-j=32" "--query-driver=/usr/bin/**/clang-*,/bin/clang,/bin/clang++,/usr/bin/gcc,/usr/bin/g++" "--clang-tidy" "--clang-tidy-checks=*" "--all-scopes-completion" "--cross-file-rename" "--completion-style=detailed" "--header-insertion-decorators" "--header-insertion=iwyu" "--pch-storage=memory" )))
(after! eglot :config (set-eglot-client! 'cc-mode '( "clangd" "--background-index" "-j=32" "--query-driver=/usr/bin/**/clang-*,/bin/clang,/bin/clang++,/usr/bin/gcc,/usr/bin/g++" "--clang-tidy" "--clang-tidy-checks=*" "--all-scopes-completion" "--cross-file-rename" "--completion-style=detailed" "--header-insertion-decorators" "--header-insertion=iwyu" "--pch-storage=memory" )))

;; (setq doom-theme 'catppuccin)
(setq doc-view-continuous t)

(setq shell-file-name (executable-find "bash"))
(setq-default vterm-shell "/usr/bin/bash")
      (setq-default explicit-shell-file-name "/usr/bin/pwsh")

(setq flycheck-clang-language-standard "c++23")

(with-eval-after-load 'corfu
  (setq corfu-auto-delay 0.5))

(with-eval-after-load 'company
  (setq company-idle-delay 0.01))

(with-eval-after-load 'company
  (setq company-tooltip-idle-delay 0.1))

(with-eval-after-load 'lsp-ui
  (setq lsp-ui-doc-delay 0.1))

(with-eval-after-load 'eldoc
  (setq eldoc-idle-delay 0.1))

(use-package flash
  :commands (flash-jump flash-treesitter)
  :bind ("s-j" . flash-jump)
  :init
  (with-eval-after-load 'evil
    (require 'flash-evil)
    (flash-evil-setup t)))
  ;; :config
  ;; (require 'flash-isearch)
  ;; (flash-isearch-mode 1))

(use-package fussy
  :config
  ;; (fussy-setup-fzf)
  (fussy-corfu-setup))

(map! :desc "Flash mode" :n "x" #'flash-evil-jump)
(map! :desc "Flash mode" :n "X" #'flash-treesitter)
(map! :desc "Up list" :i "TAB" #'up-list)
(map! :desc "Format" :n "SPC f m" #'lsp-format-buffer)
(map! :desc "Embark act" :g "C-x a a" #'embark-act)
(map! :desc "Expand" :v "S-<return>" #'er/expand-region)
(global-visual-line-mode t)

(set-default 'preview-scale-function 1.0)

(use-package! drag-stuff
   :defer t
   :init
  (map! "<M-up>"    #'drag-stuff-up
          "<M-down>"  #'drag-stuff-down
          "<M-left>"  #'drag-stuff-left
          "<M-right>" #'drag-stuff-right))

(defun my/cpp-highlights ()
  (custom-set-faces! '(lsp-face-semhl-interface :italic t)
    '(lsp-face-semhl-definition :bold t)
    '(lsp-face-semhl-static nil)
    '(lsp-face-semhl-default-library nil)
    ;; '(font-lock-type-face :inherit outline-7)
    '(font-lock-constant-face :inherit outline-7 :foreground nil)
    ;; '(lsp-face-semhl-class :inherit font-lock-builtin-face)
    '(lsp-face-semhl-namespace :italic t :bold nil :inherit font-lock-type-face)
    '(lsp-face-semhl-constant :italic t)
    '(lsp-face-semhl-parameter :italic t)))

(custom-set-faces! '(whitespace-indentation :foreground nil :background nil))

;; (add-hook 'c++-mode-hook 'my/cpp-highlights)
;; (add-hook 'c++-ts-mode-hook 'my/cpp-highlights)
(dtrt-indent-global-mode t)

(setq treesit-load-name-override-list '((c++ "libtree-sitter-cpp")))
(setq treesit-extra-load-path (list (concat doom-user-dir "treesitter/")))

(use-package! lsp-mode
  :config
  (lsp-register-client
  (make-lsp-client
    :new-connection (lsp-stdio-connection '("csharp-ls" "--features" "razor-support"))
    :activation-fn (lsp-activate-on "csharp" "cs" "razor" "cshtml")
    :server-id 'csharp-ls))
  (add-to-list 'lsp-language-id-configuration '("\\.razor" . "razor"))
    (setq lsp-disabled-clients (append lsp-disabled-clients (list "csharp-roslyn")))
    )


(use-package! web-mode
  ;; :defer t
  :config (add-to-list 'auto-mode-alist '("\\.html?\\'" . web-mode))
    (add-to-list 'auto-mode-alist '("\\.cshtml?\\'" . web-mode))
    (add-to-list 'auto-mode-alist '("\\.svelte?\\'" . web-mode))
    (setq web-mode-engines-alist '(("razor"    . "\\.cshtml\\'")
                                   ("blade"  . "\\.blade\\.")
                                   ("svelte" . "\\.svelte\\."))))


(with-eval-after-load 'helm
  (helm-autoresize-mode)
  (setq helm-move-to-line-cycle-in-source nil)
  (define-key helm-find-files-map (kbd "<C-backspace>") 'helm-find-files-up-one-level))
(setq helm-autoresize-max-height 70)

(company-posframe-mode)
(setq scroll-margin 7)
(setq scroll-conservatively 101)
(setq lsp-semantic-tokens-apply-modifiers nil)
