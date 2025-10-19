;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Bill's .emacs                                                        ;
; 12/20/08                                                             ;
; You need wb-line-number.el and the color-theme package for this to   ;
; work.  Hopefully your distro already has ido.el && time.el for your  ;
; use.                                                                 ;
;                                                                      ;
; Tested in Emacs 22 on Mac OS X 10.4.11 and Ubuntu 8.04.  It's been   ;
; a while since I tested it, but it also works in Emacs for Windows,   ;
; even with the Unix line endings.                                     ;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;; Obnoxious GUI misfeatures ;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; no menubar, toolbar, scrollbar -- only in X11/Carbon/Win32
(if window-system (menu-bar-mode 0))
(if window-system (tool-bar-mode 0))
(if window-system (set-scroll-bar-mode nil))

; no menubar on console
(if (not window-system) (menu-bar-mode 0))

; wrap at 72 cols
(setq-default fill-column 72)

; make the cursor go to the 72nd column as a goal.  nifty in that the
; cursor tends to go to the end of every line, which is usually where i
; want it anyway.
(setq-default goal-column 72)

; for custom elisp libraries
(setq load-path (cons "~/.emacs.d" load-path))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;; Color theme ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Comidia is easier on the eyes than black/green.
(require 'color-theme)
(color-theme-initialize)
(color-theme-comidia)

; Enable font magic (gicl.cs.drexel.edu/people/tjkopena/wiki)
(custom-set-variables)
(custom-set-faces)
(font-lock-mode 1)
(cond ((fboundp 'global-font-lock-mode)
       ;; if a mode supports it, turn on font lock
       (global-font-lock-mode t)
       ;; now max out the colors
       (setq font-lock-maximum-decoration t)))

; X11 default font -- use Monaco on Macs and Lucida Console on Windows
;(set-default-font "-*-clean-medium-r-normal-*-17-120-100-100-c-0-*-*")
(set-default-font "-apple-monaco-medium-r-normal--9-90-72-72-m-90-mac-roman")

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;; Useful stuff ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Display line and column numbers
(line-number-mode t)
(column-number-mode t)

; for editing style sheets -- indentation sucks but at least the high-
; lighting is there
(autoload 'css-mode "css-mode")
(setq auto-mode-alist (cons '("\\.css$" . css-mode) auto-mode-alist))

; Flexible matching.  Saves typing.
(require 'ido)
(ido-mode t)
(setq ido-enable-flex-matching t)

; Line numbering.  Doesn't quite work with AUCTeX.
(require 'wb-line-number)
(wb-line-number-enable)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;; Turn off obnoxious misfeatures ;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(fset 'yes-or-no-p 'y-or-n-p)      ; don't spell out 'yes' and 'no'
(setq inhibit-startup-message t)   ; no preachy startup message
(setq-default visible-bell t)      ; no beeping
(setq-default scroll-step 1)       ; scrolling isn't jumpy
(setq backup-directory-alist '(("." . "~/.emacs-backups"))) ; no backup
                                                            ; turds

;; shut up the compiler
(autoload 'display-time "time" "clock in status bar" t)

(if (locate-library "time")
    (progn
      (require 'time)
      (defconst display-time-day-and-date t)
      (defconst display-time-24-hr-format t)
      (display-time)
      )
    (message "Get time.el from your distro.")
  )

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;; Custom keybindings ;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(global-set-key "\C-xg" 'goto-line) ; more natural than M-g g
(global-set-key "\C-z" 'undo)       ; this doesn't suspend/iconify the
                                    ;   editor, and it fits in the win32
                                    ;   universe better anyway

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;; Enable disabled features ;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(put 'upcase-region 'disabled nil)
(put 'downcase-region 'disabled nil)
(put 'set-goal-column 'disabled nil)
