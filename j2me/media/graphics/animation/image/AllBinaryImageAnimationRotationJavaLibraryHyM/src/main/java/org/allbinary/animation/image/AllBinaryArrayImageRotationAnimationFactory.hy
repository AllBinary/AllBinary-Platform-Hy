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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.image.BaseImageAnimationFactory [BaseImageAnimationFactory])
(defclass [java_inherited_overloads] AllBinaryArrayImageRotationAnimationFactory [BaseImageAnimationFactory]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "imageArray" None))
    (. (vars self) (setdefault "angleIncrement" 0))
    None)
  (defn _init_fields [self]
    (import javax.microedition.lcdui.NullImage [NullImage])
    (setv self.imageArray NullImage.NULL_IMAGE_ARRAY)
    (when (not-in "angleIncrement" (vars self))
      (setv self.angleIncrement 0))
    None)
  (defn [staticmethod] createFactory [#^ Image image #^ int dx #^ int dy]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (setv arrayImageRotationAnimationFactory (AllBinaryArrayImageRotationAnimationFactory image (image.getWidth) (image.getHeight) (java_divide (. (AngleFactory.getInstance) TOTAL_ANGLE) (. (GameConfigurationCentral.getInstance) (getGameControlFidelity))) (AnimationBehaviorFactory.getInstance)))
    (arrayImageRotationAnimationFactory.initDXY dx dy)
    (return arrayImageRotationAnimationFactory))
  (defn [staticmethod] createFactoryA [#^ Image image #^ int dx #^ int dy #^ int angleIncrement]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (setv arrayImageRotationAnimationFactory (AllBinaryArrayImageRotationAnimationFactory image (image.getWidth) (image.getHeight) angleIncrement (AnimationBehaviorFactory.getInstance)))
    (arrayImageRotationAnimationFactory.initDXY dx dy)
    (return arrayImageRotationAnimationFactory))
  (defn __init__ [self #^ Image image #^ int width #^ int height #^ int angleIncrement #^ AnimationBehaviorFactory animationBehaviorFactory]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (. (super) (__init__ image (PrimitiveIntUtil.getArrayInstance) width height 0 0 animationBehaviorFactory))
    (__class__._init_fields self)
    (setv self.angleIncrement angleIncrement)
    (self.init)
    None)
  (defn init [self]
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (import org.allbinary.media.image.ImageToRotationImageArrayUtil [ImageToRotationImageArrayUtil])
    (self.setImageArray (. (ImageToRotationImageArrayUtil.getInstance) (generate (self.getImage) (self.getAngleIncrement) (. (AngleFactory.getInstance) TOTAL_ANGLE))))
    None)
  (defn initDXY [self #^ int dx #^ int dy]
    (setv self.animationFactoryInitializationVisitor.dx dx)
    (setv self.animationFactoryInitializationVisitor.dy dy)
    (setv self.animationFactoryInitializationVisitor.originalDx dx)
    (setv self.animationFactoryInitializationVisitor.originalDy dy)
    None)
  (defn getInstance [self #^ int instanceId]
    (import org.allbinary.animation.image.ImageArrayRotationAnimation [ImageArrayRotationAnimation])
    (import org.allbinary.animation.image.AdjustedImageArrayRotationAnimation [AdjustedImageArrayRotationAnimation])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (setv scaledImageArray (* [None] (len self.imageArray)))
    (setv size (len scaledImageArray))
    (setv image (self.getImage))
    (for [index (range 0 size)]
      (setv (get scaledImageArray index) (self.animationFactoryImageScaleUtil.createImage image (image.getWidth) (image.getHeight) self.scaleProperties.scaleWidth self.scaleProperties.scaleHeight)))
    (if (or (!= self.animationFactoryInitializationVisitor.dx 0) (!= self.animationFactoryInitializationVisitor.dy 0))
      (do
        (self.animationFactoryImageScaleUtil.processAdjust self)
        (return (AdjustedImageArrayRotationAnimation scaledImageArray (AngleInfo.getInstance (- (% (+ (int (self.getAngleIncrement)) 32768) 65536) 32768)) (. (AngleFactory.getInstance) TOTAL_ANGLE) self.animationFactoryInitializationVisitor.dx self.animationFactoryInitializationVisitor.dy (self.animationBehaviorFactory.getOrCreateInstance))))
      (return (ImageArrayRotationAnimation scaledImageArray (AngleInfo.getInstance (- (% (+ (int (self.getAngleIncrement)) 32768) 65536) 32768)) (. (AngleFactory.getInstance) TOTAL_ANGLE) (self.animationBehaviorFactory.getOrCreateInstance))))
    None)
  (defn setImageArray [self #^ (get list Image) imageArray]
    (import javax.microedition.lcdui.Image [Image])
    (setv self.imageArray imageArray)
    None)
  (defn getAngleIncrement [self]
    (return self.angleIncrement)))

; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.NullImage import NullImage
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
; from org.allbinary.game.configuration.GameConfigurationCentral import GameConfigurationCentral
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil
; from org.allbinary.math.AngleFactory import AngleFactory
; from org.allbinary.math.AngleInfo import AngleInfo
; from org.allbinary.media.image.ImageToRotationImageArrayUtil import ImageToRotationImageArrayUtil

