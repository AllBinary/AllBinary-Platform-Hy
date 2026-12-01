; Generated Code Do Not Modify
; package javax.microedition.lcdui
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import javax.microedition.lcdui.Canvas [Canvas])
(defclass [java_inherited_overloads] NullCanvas [Canvas]
  (setv #^ NullCanvas NULL_CANVAS None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn setFullScreenMode [self mode]
    None)
  (defn sizeChanged [self w h]
    None)
  (setv _declared_sizeChanged sizeChanged)
  (defn sizeChanged [self #* args #** kwargs]
    (when (and (= (+ (len args) (len kwargs)) 2) (or kwargs (and True (isinstance (get args 0) int) (not (isinstance (get args 0) bool)) (isinstance (get args 1) int) (not (isinstance (get args 1) bool)))))
      (return (__class__._declared_sizeChanged self #* args #** kwargs)))
    (return (. (super) (sizeChanged #* args #** kwargs))))
  (defn getCommandStack [self]
    (import java.util.Stack [Stack])
    (raise (RuntimeError)))
  (defn isCommand [self command]
    (raise (RuntimeError)))
  (defn addCommand [self command]
    None)
  (defn removeCommand [self command]
    None)
  (defn removeAllCommands [self]
    None)
  (defn setCommandListener [self l]
    None)
  (defn getCustomCommandListener [self]
    (raise (RuntimeError)))
  (defn isPaused [self]
    (raise (RuntimeError)))
  (defn removePauseCommand [self]
    None)
  (defn pause [self]
    None)
  (defn unPause [self]
    None)
  (defn process [self]
    None)
  (defn paint [self graphics]
    None)
  (defn destroy [self]
    None)
  (defn setPaused [self isPaused]
    (raise (RuntimeError)))
  (defn pointerDragged [self x y]
    None)
  (defn pointerPressed [self x y]
    None)
  (defn pointerReleased [self x y]
    None))

; from java.util.Stack import Stack
(defn _NullCanvas_NULL_CANVAS []
  (return (NullCanvas)))

(lazy_static NullCanvas "NULL_CANVAS" _NullCanvas_NULL_CANVAS)

