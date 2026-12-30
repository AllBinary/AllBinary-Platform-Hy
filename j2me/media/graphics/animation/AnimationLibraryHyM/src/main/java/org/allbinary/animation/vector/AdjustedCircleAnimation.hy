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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.vector.CircleAnimation [CircleAnimation])
(defclass [java_inherited_overloads] AdjustedCircleAnimation [CircleAnimation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "xAdjustment" 0))
    (. (vars self) (setdefault "yAdjustment" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "xAdjustment" (vars self))
      (setv self.xAdjustment 0))
    (when (not-in "yAdjustment" (vars self))
      (setv self.yAdjustment 0))
    None)
  (defn [staticmethod] createAnimation [#^ int width #^ int height #^ int xAdjustment #^ int yAdjustment #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv adjustedCircleAnimation (AdjustedCircleAnimation width height basicColor))
    (adjustedCircleAnimation.initXY xAdjustment yAdjustment)
    (return adjustedCircleAnimation))
  (defn [staticmethod] createW [#^ int width #^ int height #^ int innerWidth #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv adjustedCircleAnimation (AdjustedCircleAnimation width height basicColor))
    (adjustedCircleAnimation.init innerWidth)
    (return adjustedCircleAnimation))
  (defn __init__ [self #^ int width #^ int height #^ BasicColor basicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ width height basicColor))
    (__class__._init_fields self)
    None)
  (defn initXY [self #^ int xAdjustment #^ int yAdjustment]
    (setv self.xAdjustment xAdjustment)
    (setv self.yAdjustment yAdjustment)
    None)
  (defn init [self #^ int innerWidth]
    (import org.allbinary.AndroidUtil [AndroidUtil])
    (if (java_predicate AndroidUtil "isAndroid")
      (do
        (setv widthPortion (java_idiv (if (and (<= (setx _jw (* (java_idiv innerWidth 3) 10)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 7))
        (setv self.xAdjustment (if (and (<= (setx _jw (- (if (and (<= (setx _jw (- (>> (int self.width) (& (int 1) 31)) widthPortion)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (setv self.yAdjustment self.xAdjustment))
      (do
        (setv self.xAdjustment (if (and (<= (setx _jw (- (if (and (<= (setx _jw (- (>> (int self.width) (& (int 1) 31)) innerWidth)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (setv self.yAdjustment self.xAdjustment)))
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.basicSetColorUtil.setBasicColorP3 graphics (self.getBasicColorP) (self.getColor))
    (graphics.drawArc (if (and (<= (setx _jw (+ x self.xAdjustment)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ y self.yAdjustment)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) self.width self.height 0 self.TOTAL_ANGLE)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.AndroidUtil import AndroidUtil
; from org.allbinary.graphics.color.BasicColor import BasicColor

