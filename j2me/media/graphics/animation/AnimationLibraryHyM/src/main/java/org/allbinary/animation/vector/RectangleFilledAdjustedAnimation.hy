;
; AllBinary Open License Version 1
; Copyright (c) 2011 AllBinary
; 
; By agreeing to this license you and any business entity you represent are
; legally bound to the AllBinary Open License Version 1 legal agreement.
; 
; You may obtain the AllBinary Open License Version 1 legal agreement from
; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
; 
; Created By: Travis Berthelot
;  
; Generated Code Do Not Modify
; package org.allbinary.animation.vector
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.color.ColorCompositeInterface [ColorCompositeInterface])
(import org.allbinary.animation.vector.RectangleFilledAnimation [RectangleFilledAnimation])
(defclass [java_inherited_overloads] RectangleFilledAdjustedAnimation [#* (java_bases RectangleFilledAnimation ColorCompositeInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "offsetX" 0))
    (. (vars self) (setdefault "offsetY" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "offsetX" (vars self))
      (setv self.offsetX 0))
    (when (not-in "offsetY" (vars self))
      (setv self.offsetY 0))
    None)
  (defn __init__ [self #^ int width #^ int height #^ int offsetX #^ int offsetY #^ BasicColor basicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ width height basicColor))
    (__class__._init_fields self)
    (setv self.offsetX offsetX)
    (setv self.offsetY offsetY)
    (self.setBasicColorP basicColor)
    None)
  (defn nextFrame [self]
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.basicSetColorUtil.setBasicColorP3 graphics (self.getBasicColorP) (self.getColor))
    (java_super_call (super) "paintXY" graphics (if (and (<= (setx _jw (+ x self.offsetX)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ y self.offsetY)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    None)
  (defn setOffsetX [self #^ int offsetX]
    (setv self.offsetX offsetX)
    None)
  (defn setOffsetY [self #^ int offsetY]
    (setv self.offsetY offsetY)
    None)
  (defn getBasicColorP [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return (java_super_call (super) "getBasicColorP")))
  (defn setBasicColorP [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (java_super_call (super) "setBasicColorP" basicColor)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.color.BasicColor import BasicColor

