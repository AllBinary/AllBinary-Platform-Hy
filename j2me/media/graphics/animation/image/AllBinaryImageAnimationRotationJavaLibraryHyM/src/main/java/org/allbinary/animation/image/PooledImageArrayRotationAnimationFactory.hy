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
(import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
;TWB - Adjustments should be done in the resource creation and not at the animation level
(defclass PooledImageArrayRotationAnimationFactory [AnimationInterfaceFactoryInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (setv self.allBinaryImageRotationAnimationInfo (. (NullUtil.getInstance) NULL_OBJECT))
    (when (not-in "animationBehaviorFactory" (vars self))
      (setv self.animationBehaviorFactory None))
    None)
  (defn [staticmethod] createFactory [image animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (setv totalAngle (int (. (AngleFactory.getInstance) TOTAL_ANGLE)))
    (setv angleIncrement (java_divide totalAngle (. (GameConfigurationCentral.getInstance) (getGameControlFidelity))))
    (return (PooledImageArrayRotationAnimationFactory image (image.getWidth) (image.getHeight) (>> (- (image.getWidth)) 2) (>> (- (image.getHeight)) 2) angleIncrement animationBehaviorFactory)))
  (defn [staticmethod] createDXY [image dx dy animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (setv totalAngle (int (. (AngleFactory.getInstance) TOTAL_ANGLE)))
    (setv angleIncrement (java_divide totalAngle (. (GameConfigurationCentral.getInstance) (getGameControlFidelity))))
    (return (PooledImageArrayRotationAnimationFactory image (image.getWidth) (image.getHeight) dx dy angleIncrement animationBehaviorFactory)))
  (defn __init__ [self image width height dx dy angleIncrement animationBehaviorFactory]
    (import org.allbinary.animation.image.ImageArrayRotationAnimationInfo [ImageArrayRotationAnimationInfo])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (import org.allbinary.media.image.ImageToRotationImageArrayUtil [ImageToRotationImageArrayUtil])
    (__class__._init_fields self)
    (setv self.animationBehaviorFactory animationBehaviorFactory)
    (setv totalAngle (int (. (AngleFactory.getInstance) TOTAL_ANGLE)))
    (setv imageArray (. (ImageToRotationImageArrayUtil.getInstance) (generate image angleIncrement totalAngle)))
    (setv self.allBinaryImageRotationAnimationInfo (ImageArrayRotationAnimationInfo imageArray angleIncrement totalAngle dx dy))
    None)
  (defn getInstance [self instanceId]
    (import org.allbinary.animation.image.AdjustedImageArrayRotationAnimation [AdjustedImageArrayRotationAnimation])
    (import org.allbinary.animation.Animation [Animation])
    (return (AdjustedImageArrayRotationAnimation.createAdjustedImageArrayRotationAnimationInfo self.allBinaryImageRotationAnimationInfo (self.animationBehaviorFactory.getOrCreateInstance))))
  (defn setInitialScale [self scaleProperties]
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

