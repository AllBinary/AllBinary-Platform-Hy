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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.image.BaseImageAnimationFactory [BaseImageAnimationFactory])
(defclass [java_inherited_overloads] AllBinaryHTMLImageRotationAnimationFactory [BaseImageAnimationFactory]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "angleIncrement" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "angleIncrement" (vars self))
      (setv self.angleIncrement 0))
    None)
  (defn [staticmethod] createFactoryADXY [#^ Image image #^ int width #^ int height #^ int dx #^ int dy #^ int angleIncrement #^ AnimationBehaviorFactory animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (setv htmlImageRotationAnimationFactory (AllBinaryHTMLImageRotationAnimationFactory image width height angleIncrement animationBehaviorFactory))
    (htmlImageRotationAnimationFactory.init dx dy)
    (return htmlImageRotationAnimationFactory))
  (defn __init__ [self #^ Image image #^ int width #^ int height #^ int angleIncrement #^ AnimationBehaviorFactory animationBehaviorFactory]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (. (super) (__init__ image (PrimitiveIntUtil.getArrayInstance) width height 0 0 animationBehaviorFactory))
    (__class__._init_fields self)
    (setv self.angleIncrement angleIncrement)
    None)
  (defn init [self #^ int dx #^ int dy]
    (setv self.animationFactoryInitializationVisitor.dx dx)
    (setv self.animationFactoryInitializationVisitor.dy dy)
    (setv self.animationFactoryInitializationVisitor.originalDx dx)
    (setv self.animationFactoryInitializationVisitor.originalDy dy)
    None)
  (defn getInstance [self #^ int instanceId]
    (import org.allbinary.animation.image.AllBinaryHTMLImageRotationAnimation [AllBinaryHTMLImageRotationAnimation])
    (import org.allbinary.animation.image.AllBinaryAdjustedHTMLImageRotationAnimation [AllBinaryAdjustedHTMLImageRotationAnimation])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.media.image.ImageCopyUtil [ImageCopyUtil])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (setv scaledImage (self.animationFactoryImageScaleUtil.createImage (self.getImage) self.animationFactoryInitializationVisitor.width self.animationFactoryInitializationVisitor.height self.scaleProperties.scaleWidth self.scaleProperties.scaleHeight))
    (setv copyOfScaledImage (. (ImageCopyUtil.getInstance) (createImage scaledImage)))
    (if (or (!= self.animationFactoryInitializationVisitor.dx 0) (!= self.animationFactoryInitializationVisitor.dy 0))
      (do
        (self.animationFactoryImageScaleUtil.processAdjust self)
        (return (AllBinaryAdjustedHTMLImageRotationAnimation scaledImage copyOfScaledImage (AngleInfo.getInstance (self.getAngleIncrement)) (. (AngleFactory.getInstance) TOTAL_ANGLE) self.animationFactoryInitializationVisitor.dx self.animationFactoryInitializationVisitor.dy (self.animationBehaviorFactory.getOrCreateInstance))))
      (return (AllBinaryHTMLImageRotationAnimation scaledImage copyOfScaledImage (AngleInfo.getInstance self.angleIncrement) (. (AngleFactory.getInstance) TOTAL_ANGLE) (self.animationBehaviorFactory.getOrCreateInstance))))
    None)
  (defn getAngleIncrement [self]
    (return self.angleIncrement)))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
; from org.allbinary.game.configuration.GameConfigurationCentral import GameConfigurationCentral
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil
; from org.allbinary.media.image.ImageCopyUtil import ImageCopyUtil
; from org.allbinary.math.AngleFactory import AngleFactory
; from org.allbinary.math.AngleInfo import AngleInfo

