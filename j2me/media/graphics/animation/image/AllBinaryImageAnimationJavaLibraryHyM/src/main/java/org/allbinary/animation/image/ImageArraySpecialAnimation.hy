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
; package org.allbinary.animation.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.special.SpecialAnimationInterface [SpecialAnimationInterface])
(import org.allbinary.animation.image.ImageArrayAnimation [ImageArrayAnimation])
(defclass [java_inherited_overloads] ImageArraySpecialAnimation [#* (java_bases ImageArrayAnimation SpecialAnimationInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "timeDelayHelper" None))
    (. (vars self) (setdefault "loopCount" 0))
    (. (vars self) (setdefault "loopCountTotal" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv self.timeDelayHelper (TimeDelayHelper 270))
    (setv self.loopCount 0)
    (setv self.loopCountTotal 1)
    None)
  (defn __init__ [self #^ (get list Image) imageArray #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (. (super) (__init__ imageArray animationBehavior))
    (__class__._init_fields self)
    (self.reset)
    None)
  (defn getLoopCount [self]
    (return self.loopCount))
  (defn setLastFrame [self]
    (self.circularIndexUtil.setIndex (- (self.circularIndexUtil.getSize) 1))
    None)
  (defn reset [self]
    (self.setFrame (- (self.getSize) 1))
    (setv self.loopCount 0)
    None)
  (defn nextFrame [self]
    (import org.allbinary.time.GameTickTimeDelayHelperFactory [GameTickTimeDelayHelperFactory])
    (when (> (self.getFrame) 0)
      (when (self.timeDelayHelper.isTime (. (GameTickTimeDelayHelperFactory.getInstance) startTime))
        (self.previousFrame)
        (when (= (self.getFrame) 0)
          (setv self.loopCount (if (!= self.loopCount 2147483647) (+ self.loopCount 1) (- 2147483648))))))
    None)
  (defn isComplete [self]
    (if (or (< self.loopCount self.loopCountTotal) (!= (self.getFrame) 0))
      (return False)
      (return True))
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (setv x (- (. (DisplayInfoSingleton.getInstance) (getLastHalfWidth)) (>> (. (self.getImage (self.circularIndexUtil.getIndex)) (getWidth)) 1)))
    (setv y 5)
    (java_super_call (super) "paintXY" graphics x y)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper

