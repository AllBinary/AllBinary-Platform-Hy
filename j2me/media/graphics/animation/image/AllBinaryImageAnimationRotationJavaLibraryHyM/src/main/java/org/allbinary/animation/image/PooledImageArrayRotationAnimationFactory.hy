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
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
;TWB - Adjustments should be done in the resource creation and not at the animation level
(defclass PooledImageArrayRotationAnimationFactory [AnimationInterfaceFactoryInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (setv self.allBinaryImageRotationAnimationInfo (. (NullUtil.getInstance) NULL_OBJECT))
    (when (not-in "animationBehaviorFactory" (vars self))
      (setv self.animationBehaviorFactory None))
    None)
  (defn [staticmethod] createFactory [#^ Image image #^ AnimationBehaviorFactory animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (setv totalAngle (. (AngleFactory.getInstance) TOTAL_ANGLE))
    (setv angleIncrement (java_divide totalAngle (. (GameConfigurationCentral.getInstance) (getGameControlFidelity))))
    (return (PooledImageArrayRotationAnimationFactory image (image.getWidth) (image.getHeight) (>> (- (image.getWidth)) 2) (>> (- (image.getHeight)) 2) angleIncrement animationBehaviorFactory)))
  (defn [staticmethod] createDXY [#^ Image image #^ int dx #^ int dy #^ AnimationBehaviorFactory animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (setv totalAngle (. (AngleFactory.getInstance) TOTAL_ANGLE))
    (setv angleIncrement (java_divide totalAngle (. (GameConfigurationCentral.getInstance) (getGameControlFidelity))))
    (return (PooledImageArrayRotationAnimationFactory image (image.getWidth) (image.getHeight) dx dy angleIncrement animationBehaviorFactory)))
  (defn __init__ [self #^ Image image #^ int width #^ int height #^ int dx #^ int dy #^ int angleIncrement #^ AnimationBehaviorFactory animationBehaviorFactory]
    (import org.allbinary.animation.image.ImageArrayRotationAnimationInfo [ImageArrayRotationAnimationInfo])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (import org.allbinary.media.image.ImageToRotationImageArrayUtil [ImageToRotationImageArrayUtil])
    (__class__._init_fields self)
    (setv self.animationBehaviorFactory animationBehaviorFactory)
    (setv totalAngle (. (AngleFactory.getInstance) TOTAL_ANGLE))
    (setv imageArray (. (ImageToRotationImageArrayUtil.getInstance) (generate image angleIncrement totalAngle)))
    (setv self.allBinaryImageRotationAnimationInfo (ImageArrayRotationAnimationInfo imageArray angleIncrement totalAngle dx dy))
    None)
  (defn getInstance [self #^ int instanceId]
    (import org.allbinary.animation.image.AdjustedImageArrayRotationAnimation [AdjustedImageArrayRotationAnimation])
    (import org.allbinary.animation.Animation [Animation])
    (return (AdjustedImageArrayRotationAnimation.createAdjustedImageArrayRotationAnimationInfo self.allBinaryImageRotationAnimationInfo (self.animationBehaviorFactory.getOrCreateInstance))))
  (defn setInitialScale [self #^ ScaleProperties scaleProperties]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
; from org.allbinary.game.configuration.GameConfigurationCentral import GameConfigurationCentral
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.math.AngleFactory import AngleFactory
; from org.allbinary.media.ScaleProperties import ScaleProperties
; from org.allbinary.media.image.ImageToRotationImageArrayUtil import ImageToRotationImageArrayUtil

