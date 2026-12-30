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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
(defclass AllBinaryFlickerAndroidImageRotationAnimationFactory [AnimationInterfaceFactoryInterface]
  (defn _init_fields [self]
    (import javax.microedition.lcdui.NullImage [NullImage])
    (setv self.image NullImage.NULL_IMAGE)
    (when (not-in "angleIncrement" (vars self))
      (setv self.angleIncrement 0))
    (when (not-in "animationBehaviorFactory" (vars self))
      (setv self.animationBehaviorFactory None))
    None)
  (defn __init__ [self #^ Image image #^ int width #^ int height #^ int angleIncrement #^ AnimationBehaviorFactory animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (__class__._init_fields self)
    (self.setImage image)
    (setv self.angleIncrement angleIncrement)
    (setv self.animationBehaviorFactory animationBehaviorFactory)
    None)
  (defn getInstance [self #^ int instanceId]
    (import org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimation [AllBinaryFlickerAndroidImageRotationAnimation])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.media.image.ImageCopyUtil [ImageCopyUtil])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (setv image (. (ImageCopyUtil.getInstance) (createImage (self.getImage))))
    (return (AllBinaryFlickerAndroidImageRotationAnimation (self.getImage) image (AngleInfo.getInstance self.angleIncrement) (. (AngleFactory.getInstance) TOTAL_ANGLE) (self.animationBehaviorFactory.getOrCreateInstance))))
  (defn getAngleIncrement [self]
    (return self.angleIncrement))
  (defn setImage [self #^ Image image]
    (import javax.microedition.lcdui.Image [Image])
    (setv self.image image)
    None)
  (defn getImage [self]
    (import javax.microedition.lcdui.Image [Image])
    (return self.image))
  (defn setInitialScale [self #^ ScaleProperties scaleProperties]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    None))

; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.NullImage import NullImage
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.media.image.ImageCopyUtil import ImageCopyUtil
; from org.allbinary.math.AngleFactory import AngleFactory
; from org.allbinary.math.AngleInfo import AngleInfo
; from org.allbinary.media.ScaleProperties import ScaleProperties

