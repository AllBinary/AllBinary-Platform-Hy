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
(import org.allbinary.animation.image.BaseImageAnimationFactory [BaseImageAnimationFactory])
(defclass [java_inherited_overloads] AllBinaryAndroidImageRotationAnimationFactory [BaseImageAnimationFactory]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "angleIncrement" 0))
    (. (vars self) (setdefault "resizeCanvasForRotation" False))
    None)
  (defn _init_fields [self]
    (when (not-in "angleIncrement" (vars self))
      (setv self.angleIncrement 0))
    (when (not-in "resizeCanvasForRotation" (vars self))
      (setv self.resizeCanvasForRotation False))
    None)
  (defn [staticmethod] createFactory [image width height animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (return (AllBinaryAndroidImageRotationAnimationFactory image width height (- (% (+ (int (java_divide (. (AngleFactory.getInstance) TOTAL_ANGLE) (. (GameConfigurationCentral.getInstance) (getGameControlFidelity)))) 32768) 65536) 32768) animationBehaviorFactory False)))
  (defn [staticmethod] createFactoryA [image width height angleIncrement animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (return (AllBinaryAndroidImageRotationAnimationFactory image width height angleIncrement animationBehaviorFactory False)))
  (defn [staticmethod] createFactoryU [image animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (setv androidImageRotationAnimationFactory (AllBinaryAndroidImageRotationAnimationFactory image (image.getWidth) (image.getHeight) (- (% (+ (int (java_divide (. (AngleFactory.getInstance) TOTAL_ANGLE) (. (GameConfigurationCentral.getInstance) (getGameControlFidelity)))) 32768) 65536) 32768) animationBehaviorFactory False))
    (androidImageRotationAnimationFactory.init (>> (- (image.getWidth)) 2) (>> (- (image.getHeight)) 2))
    (return androidImageRotationAnimationFactory))
  (defn [staticmethod] createFactoryDXYU [image dx dy animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (setv androidImageRotationAnimationFactory (AllBinaryAndroidImageRotationAnimationFactory image (image.getWidth) (image.getHeight) (- (% (+ (int (java_divide (. (AngleFactory.getInstance) TOTAL_ANGLE) (. (GameConfigurationCentral.getInstance) (getGameControlFidelity)))) 32768) 65536) 32768) animationBehaviorFactory False))
    (androidImageRotationAnimationFactory.init dx dy)
    (return androidImageRotationAnimationFactory))
  (defn [staticmethod] createFactoryADXY [image width height dx dy angleIncrement animationBehaviorFactory resizeCanvasForRotation]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (setv androidImageRotationAnimationFactory (AllBinaryAndroidImageRotationAnimationFactory image width height angleIncrement animationBehaviorFactory resizeCanvasForRotation))
    (androidImageRotationAnimationFactory.init dx dy)
    (return androidImageRotationAnimationFactory))
  (defn init [self dx dy]
    (setv self.animationFactoryInitializationVisitor.dx dx)
    (setv self.animationFactoryInitializationVisitor.dy dy)
    (setv self.animationFactoryInitializationVisitor.originalDx dx)
    (setv self.animationFactoryInitializationVisitor.originalDy dy)
    None)
  (defn __init__ [self image width height angleIncrement animationBehaviorFactory resizeCanvasForRotation]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (. (super) (__init__ image (PrimitiveIntUtil.getArrayInstance) width height 0 0 animationBehaviorFactory))
    (__class__._init_fields self)
    (setv self.angleIncrement angleIncrement)
    (setv self.resizeCanvasForRotation resizeCanvasForRotation)
    None)
  (defn getCanvasImage [self]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.media.image.ImageCopyUtil [ImageCopyUtil])
    (setv features (Features.getInstance))
    (if (and self.resizeCanvasForRotation (not (features.isDefault (. (OpenGLFeatureFactory.getInstance) OPENGL))))
      (return (. (ImageCopyUtil.getInstance) (createImageScale (self.getImage) 1.44 False)))
      (return (self.getImage)))
    None)
  (defn getInstance [self instanceId]
    (import org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimation [AllBinaryFlickerAndroidImageRotationAnimation])
    (import org.allbinary.animation.image.AllBinaryAdjustedAndroidImageRotationAnimation [AllBinaryAdjustedAndroidImageRotationAnimation])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.media.image.ImageCopyUtil [ImageCopyUtil])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (setv canvasImage (self.getCanvasImage))
    (setv scaledImage (self.animationFactoryImageScaleUtil.createImage canvasImage self.animationFactoryInitializationVisitor.width self.animationFactoryInitializationVisitor.height self.scaleProperties.scaleWidth self.scaleProperties.scaleHeight))
    (setv copyOfScaledImage (. (ImageCopyUtil.getInstance) (createImage scaledImage)))
    (if (or (!= self.animationFactoryInitializationVisitor.dx 0) (!= self.animationFactoryInitializationVisitor.dy 0))
      (do
        (self.animationFactoryImageScaleUtil.processAdjust self)
        (return (AllBinaryAdjustedAndroidImageRotationAnimation scaledImage copyOfScaledImage (AngleInfo.getInstance self.angleIncrement) (. (AngleFactory.getInstance) TOTAL_ANGLE) self.animationFactoryInitializationVisitor.dx self.animationFactoryInitializationVisitor.dy (self.animationBehaviorFactory.getOrCreateInstance))))
      (return (AllBinaryFlickerAndroidImageRotationAnimation scaledImage copyOfScaledImage (AngleInfo.getInstance self.angleIncrement) (. (AngleFactory.getInstance) TOTAL_ANGLE) (self.animationBehaviorFactory.getOrCreateInstance))))
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
; from org.allbinary.game.configuration.GameConfigurationCentral import GameConfigurationCentral
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil
; from org.allbinary.media.image.ImageCopyUtil import ImageCopyUtil
; from org.allbinary.math.AngleFactory import AngleFactory
; from org.allbinary.math.AngleInfo import AngleInfo

