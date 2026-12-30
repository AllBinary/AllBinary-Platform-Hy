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
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
(defclass CustomTextAnimationFactory [AnimationInterfaceFactoryInterface]
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "animationBehaviorFactory" (vars self))
      (setv self.animationBehaviorFactory None))
    (setv self.basicColor (. (BasicColorFactory.getInstance) BLACK))
    (when (not-in "text" (vars self))
      (setv self.text None))
    (when (not-in "initScaleHeight" (vars self))
      (setv self.initScaleHeight 0))
    (setv self.dx 0)
    (setv self.dy 0)
    (when (not-in "font" (vars self))
      (setv self.font None))
    (when (not-in "scaleProperties" (vars self))
      (setv self.scaleProperties None))
    None)
  (defn [staticmethod] createDXY [#^ str text #^ int fontSize #^ int dx #^ int dy #^ AnimationBehaviorFactory animationBehaviorFactory]
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (setv customTextAnimationFactory (CustomTextAnimationFactory text fontSize animationBehaviorFactory))
    (setv customTextAnimationFactory.dx dx)
    (setv customTextAnimationFactory.dy dy)
    (return customTextAnimationFactory))
  (defn __init__ [self #^ str text #^ int fontSize #^ AnimationBehaviorFactory animationBehaviorFactory]
    (import javax.microedition.lcdui.Font [Font])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    (__class__._init_fields self)
    (setv self.scaleProperties (ScaleProperties))
    (setv self.text text)
    (setv self.scaleProperties.scaleHeight (if (and (<= (setx _jw (- fontSize (java_idiv fontSize 4))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.initScaleHeight self.scaleProperties.scaleHeight)
    (setv self.animationBehaviorFactory animationBehaviorFactory)
    (setv self.font (Font.getFont Font.FACE_SYSTEM Font.STYLE_PLAIN self.initScaleHeight))
    None)
  (defn getInstance [self #^ int instanceId]
    (import org.allbinary.animation.text.CustomTextAnimation [CustomTextAnimation])
    (import org.allbinary.animation.text.AdjustCustomTextAnimation [AdjustCustomTextAnimation])
    (import org.allbinary.animation.Animation [Animation])
    (setv customTextAnimation None)
    (if (or (!= self.dx 0) (!= self.dy 0))
      (setv customTextAnimation (AdjustCustomTextAnimation self.text self.scaleProperties.scaleHeight self.dx self.dy (self.animationBehaviorFactory.getOrCreateInstance)))
      (setv customTextAnimation (CustomTextAnimation self.text self.scaleProperties.scaleHeight (self.animationBehaviorFactory.getOrCreateInstance))))
    (customTextAnimation.setBasicColorP self.basicColor)
    (return customTextAnimation))
  (defn setInitialScale [self #^ ScaleProperties scaleProperties]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    None)
  (defn getWidth [self]
    (return (self.font.stringWidth self.text)))
  (defn getHeight [self]
    (return (self.font.getHeight))))

; from javax.microedition.lcdui.Font import Font
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.media.ScaleProperties import ScaleProperties

