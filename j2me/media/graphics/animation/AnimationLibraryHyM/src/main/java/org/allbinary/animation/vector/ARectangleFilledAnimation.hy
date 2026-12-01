; Generated Code Do Not Modify
; package org.allbinary.animation.vector
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.animation.vector.RectangleFilledAnimation [RectangleFilledAnimation])
(defclass [java_inherited_overloads] ARectangleFilledAnimation [RectangleFilledAnimation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "x" 0))
    (. (vars self) (setdefault "y" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "x" (vars self))
      (setv self.x 0))
    (when (not-in "y" (vars self))
      (setv self.y 0))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (. (super) (__init__ 0 0 (. (BasicColorFactory.getInstance) BLACK)))
    (__class__._init_fields self)
    None)
  (defn nextFrame [self]
    None)
  (defn paintXY [self graphics unusedX unusedY]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paintXY" graphics self.x self.y)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory

