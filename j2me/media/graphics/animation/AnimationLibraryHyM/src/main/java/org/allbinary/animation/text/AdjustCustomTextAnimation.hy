; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.animation.text
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.text.CustomTextAnimation [CustomTextAnimation])
(defclass [java_inherited_overloads] AdjustCustomTextAnimation [CustomTextAnimation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "dx" 0))
    (. (vars self) (setdefault "dy" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "dx" (vars self))
      (setv self.dx 0))
    (when (not-in "dy" (vars self))
      (setv self.dy 0))
    None)
  (defn __init__ [self #^ str text #^ int fontSize #^ int dx #^ int dy #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (. (super) (__init__ text fontSize animationBehavior))
    (__class__._init_fields self)
    (setv self.dx dx)
    (setv self.dy dy)
    None)
  (defn getDx [self]
    (return self.dx))
  (defn setDx [self #^ int dx]
    (setv self.dx dx)
    None)
  (defn getDy [self]
    (return self.dy))
  (defn setDy [self #^ int dy]
    (setv self.dy dy)
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paintXY" graphics (if (and (<= (setx _jw (+ x self.dx)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ y self.dy)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior

