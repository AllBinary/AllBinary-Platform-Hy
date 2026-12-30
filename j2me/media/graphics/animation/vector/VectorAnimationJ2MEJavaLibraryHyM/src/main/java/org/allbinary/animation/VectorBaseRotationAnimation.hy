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
; package org.allbinary.animation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.RotationAnimation [RotationAnimation])
(import org.allbinary.animation.VectorAnimationInterface [VectorAnimationInterface])
(defclass [java_inherited_overloads] VectorBaseRotationAnimation [#* (java_bases RotationAnimation VectorAnimationInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "currentPoints" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (setv self.currentPoints (. (NullUtil.getInstance) NULL_INT_ARRAY_ARRAY_ARRAY))
    None)
  (defn __init__ [self #^ AngleInfo angleInfo #^ (get list (get list (get list int))) currentPoints #^ BasicColor basicColor #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (. (super) (__init__ angleInfo (CircularIndexUtil.createInstance (java_divide 360 (. (angleInfo.getAngleIncrementInfo) (getAngleIncrement)))) animationBehavior))
    (__class__._init_fields self)
    (self.setPoints currentPoints)
    (self.setBasicColorP basicColor)
    None)
  (defn getAnimationSize [self]
    (return (self.getSize)))
  (defn getFrame [self]
    (return (self.circularIndexUtil.getIndex)))
  (defn setFrame [self #^ int index]
    (self.circularIndexUtil.setIndex index)
    None)
  (defn nextFrame [self]
    (self.circularIndexUtil.next)
    None)
  (defn previousFrame [self]
    (self.circularIndexUtil.previous)
    None)
  (defn getSize [self]
    (return (len self.currentPoints)))
  (defn setSequence [self #^ (get list int) sequence]
    None)
  (defn getSequence [self]
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (return (PrimitiveIntUtil.getArrayInstance)))
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.basicSetColorUtil.setBasicColorP graphics self.basicColor)
    (try
      (setv nextPointX 0)
      (setv nextPointY 0)
      (setv nextPoint None)
      (setv point None)
      (setv currentPointsFrame (get self.currentPoints (self.circularIndexUtil.getIndex)))
      (setv size (len currentPointsFrame))
      (setv index (if (and (<= (setx _jw (- size 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
        (setv nextPoint (get currentPointsFrame index))
        (setv point (get currentPointsFrame (+ index 1)))
        (setv nextPointX (get nextPoint 0))
        (setv nextPointY (get nextPoint 1))
        (if (!= nextPointX 1000)
          (graphics.drawLine (if (and (<= (setx _jw (+ (get point 0) x)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ (get point 1) y)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ nextPointX x)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ nextPointY y)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
          (setv index (if (!= index (- 2147483648)) (- index 1) 2147483647))))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "paintVectors" e)))
    None)
  (defn getPoints [self #^ int frame]
    (return (get self.currentPoints frame)))
  (defn setPoints [self #^ (get list (get list (get list int))) currentPoints]
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (setv self.currentPoints currentPoints)
    (setv self.circularIndexUtil (CircularIndexUtil.createInstance (len self.currentPoints)))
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
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil
; from org.allbinary.math.AngleInfo import AngleInfo
; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil

