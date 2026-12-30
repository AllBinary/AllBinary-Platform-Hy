; Generated Code Do Not Modify
; package org.allbinary.animation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
(defclass [java_inherited_overloads] FillAnimation [IndexedAnimation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "pixelBuffer" None))
    (. (vars self) (setdefault "width" 0))
    (. (vars self) (setdefault "height" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "pixelBuffer" (vars self))
      (setv self.pixelBuffer None))
    (when (not-in "width" (vars self))
      (setv self.width 0))
    (when (not-in "height" (vars self))
      (setv self.height 0))
    None)
  (defn __init__ [self #^ (get list int) pixelBuffer #^ int width #^ int height #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (. (super) (__init__ animationBehavior))
    (__class__._init_fields self)
    (setv self.width 100)
    (setv self.height 100)
    (setv self.pixelBuffer pixelBuffer)
    None)
  (defn setBasicColorP [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv changed False)
    (when (or (is (self.getBasicColorP) None) (!= (int (self.getBasicColorP)) (int basicColor)))
      (setv changed True))
    (java_super_call (super) "setBasicColorP" basicColor)
    (when changed
      (self.updateModifiers))
    None)
  (defn changeBasicColor [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv changed False)
    (when (or (is (self.getChangeBasicColor) None) (!= (int (self.getChangeBasicColor)) (int basicColor)))
      (setv changed True))
    (java_super_call (super) "changeBasicColor" basicColor)
    (when changed
      (self.updateModifiers))
    None)
  (defn setAlpha [self #^ int alpha]
    (setv changed False)
    (when (!= self.alphaP alpha)
      (setv changed True))
    (java_super_call (super) "setAlpha" alpha)
    (when changed
      (self.updateModifiers))
    None)
  (defn setScale [self #^ float scaleX #^ float scaleY]
    None)
  (defn setMaxScale [self #^ float maxScaleX #^ float maxScaleY]
    None)
  (defn updateModifiers [self]
    None)
  (defn paint [self #^ Graphics g]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (g.drawRGB self.pixelBuffer 0 self.width 0 0 self.width self.height True)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.color.BasicColor import BasicColor

