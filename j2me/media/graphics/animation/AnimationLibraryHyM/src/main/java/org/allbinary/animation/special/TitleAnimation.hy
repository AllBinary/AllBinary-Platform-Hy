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
; package org.allbinary.animation.special
(import __future__ [annotations])
(import time)
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.special.SpecialAnimation [SpecialAnimation])
(defclass [java_inherited_overloads] TitleAnimation [SpecialAnimation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "systemWrapper" None))
    (. (vars self) (setdefault "deltaX" 0.0))
    (. (vars self) (setdefault "deltaY" 0.0))
    (. (vars self) (setdefault "deltaZ" 0.0))
    (. (vars self) (setdefault "basicColorArray" None))
    (. (vars self) (setdefault "dxArray" None))
    (. (vars self) (setdefault "dyArray" None))
    (. (vars self) (setdefault "widthP" 0))
    (. (vars self) (setdefault "animationInterfaceArray" None))
    (. (vars self) (setdefault "sizeP" 0))
    (. (vars self) (setdefault "y" 0))
    (. (vars self) (setdefault "lastFrameStartTime" 0))
    (. (vars self) (setdefault "displayInfoSingleton" None))
    (. (vars self) (setdefault "CLEAR_COLOR" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.logic.ABSystemWrapper [ABSystemWrapper])
    (setv self.systemWrapper (ABSystemWrapper.getInstance))
    (when (not-in "deltaX" (vars self))
      (setv self.deltaX 0.0))
    (when (not-in "deltaY" (vars self))
      (setv self.deltaY 0.0))
    (when (not-in "deltaZ" (vars self))
      (setv self.deltaZ 0.0))
    (when (not-in "basicColorArray" (vars self))
      (setv self.basicColorArray None))
    (when (not-in "dxArray" (vars self))
      (setv self.dxArray None))
    (when (not-in "dyArray" (vars self))
      (setv self.dyArray None))
    (when (not-in "widthP" (vars self))
      (setv self.widthP 0))
    (when (not-in "animationInterfaceArray" (vars self))
      (setv self.animationInterfaceArray None))
    (when (not-in "sizeP" (vars self))
      (setv self.sizeP 0))
    (when (not-in "y" (vars self))
      (setv self.y 0))
    (when (not-in "lastFrameStartTime" (vars self))
      (setv self.lastFrameStartTime 0))
    (setv self.displayInfoSingleton (DisplayInfoSingleton.getInstance))
    (setv self.CLEAR_COLOR (. (BasicColorFactory.getInstance) CLEAR_COLOR))
    None)
  (defn [staticmethod] createAnimation [#^ (get list IndexedAnimation) animationInterfaceArray #^ (get list BasicColor) basicColorArray #^ (get list int) dxArray #^ (get list int) dyArray #^ int y #^ int width]
    (import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
    (import org.allbinary.animation.IndexedAnimationBehavior [IndexedAnimationBehavior])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return (TitleAnimation animationInterfaceArray basicColorArray dxArray dyArray y width (IndexedAnimationBehavior 1 250))))
  (defn __init__ [self #^ (get list IndexedAnimation) animationInterfaceArray #^ (get list BasicColor) basicColorArray #^ (get list int) dxArray #^ (get list int) dyArray #^ int y #^ int width #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ animationBehavior))
    (__class__._init_fields self)
    (setv self.lastFrameStartTime (self.systemWrapper.currentTimeMillis))
    (setv self.animationInterfaceArray animationInterfaceArray)
    (setv self.sizeP (len self.animationInterfaceArray))
    (setv self.basicColorArray basicColorArray)
    (setv self.dxArray dxArray)
    (setv self.dyArray dyArray)
    (setv self.y y)
    (setv self.widthP width)
    (self.reset)
    None)
  (defn nextFrame [self]
    (import org.allbinary.animation.IndexedAnimationBehavior [IndexedAnimationBehavior])
    (setv currentTime (self.systemWrapper.currentTimeMillis))
    (setv totalTimeElapsed (if (and (<= (setx _jw (- currentTime self.lastFrameStartTime)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))
    (setv indexedAnimationBehavior (self.getAnimationBehavior))
    (when (> totalTimeElapsed indexedAnimationBehavior.frameDelayTime)
      (self.previousFrame)
      (setv self.lastFrameStartTime currentTime))
    (when (= (. (get self.animationInterfaceArray 0) (getFrame)) 0)
      (setv indexedAnimationBehavior.loopIndex (if (!= indexedAnimationBehavior.loopIndex 2147483647) (+ indexedAnimationBehavior.loopIndex 1) (- 2147483648))))
    None)
  (defn isComplete [self]
    (import org.allbinary.animation.IndexedAnimationBehavior [IndexedAnimationBehavior])
    (setv indexedAnimationBehavior (self.getAnimationBehavior))
    (if (or (= indexedAnimationBehavior.loopTotal (- 1)) (< indexedAnimationBehavior.loopIndex indexedAnimationBehavior.loopTotal) (!= (self.getFrame) 0))
      (return False)
      (return True))
    None)
  (defn setSequence [self #^ (get list int) sequence]
    None)
  (defn getSequence [self]
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (return (PrimitiveIntUtil.getArrayInstance)))
  (defn getSize [self]
    (return (. (get self.animationInterfaceArray 0) (getSize))))
  (defn getFrame [self]
    (return (. (get self.animationInterfaceArray 0) (getFrame))))
  (defn setFrame [self #^ int frame]
    (for [index (range 0 self.sizeP)]
      (. (get self.animationInterfaceArray index) (setFrame frame)))
    None)
  (defn setLastFrame [self]
    (self.setFrame (if (and (<= (setx _jw (- (self.getSize) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    None)
  (defn reset [self]
    (import org.allbinary.animation.IndexedAnimationBehavior [IndexedAnimationBehavior])
    (self.setLastFrame)
    (setv indexedAnimationBehavior (self.getAnimationBehavior))
    (indexedAnimationBehavior.reset)
    None)
  (defn previousFrame [self]
    (for [index (range 0 self.sizeP)]
      (. (get self.animationInterfaceArray index) (previousFrame)))
    None)
  (defn paintFrameXY [self #^ Graphics graphics #^ int frame #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.setFrame frame)
    (self.paintXY graphics x y)
    None)
  (defn paintXY [self #^ Graphics graphics #^ int ax #^ int ay]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (setv x 0)
    (when (!= self.widthP (- 2147483648))
      (setv x (java_divide (- (self.displayInfoSingleton.getLastWidth) self.widthP) 2)))
    (setv deltaX 0)
    (setv deltaY 0)
    (for [index (range 0 self.sizeP)]
      (setv deltaX (if (and (<= (setx _jw (+ (get self.dxArray index) x)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv deltaY (if (and (<= (setx _jw (+ (get self.dyArray index) self.y)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (when (is-not (get self.basicColorArray index) self.CLEAR_COLOR)
        (self.basicSetColorUtil.setBasicColorP graphics (get self.basicColorArray index)))
      (. (get self.animationInterfaceArray index) (paintXY graphics deltaX deltaY)))
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.animation.IndexedAnimation import IndexedAnimation
; from org.allbinary.animation.IndexedAnimationBehavior import IndexedAnimationBehavior
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.logic.ABSystemWrapper import ABSystemWrapper
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil

