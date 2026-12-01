; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import javax.microedition.lcdui.Canvas [Canvas])
;Temp should not be in any build
(defclass [java_inherited_overloads] NullDisplayable [Canvas]
  (setv #^ NullDisplayable SINGLETON None)
  (defn [staticmethod] getInstance []
    (return NullDisplayable.SINGLETON))
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn paint [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None))

; from javax.microedition.lcdui.Graphics import Graphics
(defn _NullDisplayable_SINGLETON []
  (return (NullDisplayable)))

(lazy_static NullDisplayable "SINGLETON" _NullDisplayable_SINGLETON)

