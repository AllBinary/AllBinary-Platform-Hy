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
(defclass [java_inherited_overloads] AllBinaryJ2SEImageRotationAnimationFactory [BaseImageAnimationFactory]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "angleIncrementP" 0))
    (. (vars self) (setdefault "resizeCanvasForRotation" False))
    None)
  (defn _init_fields [self]
    (when (not-in "angleIncrementP" (vars self))
      (setv self.angleIncrementP 0))
    (when (not-in "resizeCanvasForRotation" (vars self))
      (setv self.resizeCanvasForRotation False))
    None)
  (defn [staticmethod] createDXY [#^ Image image #^ int width #^ int height #^ int dx #^ int dy #^ int angleIncrement #^ AnimationBehaviorFactory animationBehaviorFactory #^ bool resizeCanvasForRotation]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (setv imageRotationAnimationFactory (AllBinaryJ2SEImageRotationAnimationFactory image width height angleIncrement animationBehaviorFactory resizeCanvasForRotation))
    (setv imageRotationAnimationFactory.animationFactoryInitializationVisitor.dx dx)
    (setv imageRotationAnimationFactory.animationFactoryInitializationVisitor.dy dy)
    (setv imageRotationAnimationFactory.animationFactoryInitializationVisitor.originalDx dx)
    (setv imageRotationAnimationFactory.animationFactoryInitializationVisitor.originalDy dy)
    (return imageRotationAnimationFactory))
  (defn __init__ [self #^ Image image #^ int width #^ int height #^ int angleIncrement #^ AnimationBehaviorFactory animationBehaviorFactory #^ bool resizeCanvasForRotation]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (. (super) (__init__ image (PrimitiveIntUtil.getArrayInstance) width height 0 0 animationBehaviorFactory))
    (__class__._init_fields self)
    (setv self.angleIncrementP angleIncrement)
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
  (defn getInstance [self #^ int instanceId]
    (import org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimation [AllBinaryJ2SEImageRotationAnimation])
    (import org.allbinary.animation.image.AllBinaryAdjustedJ2SEImageRotationAnimation [AllBinaryAdjustedJ2SEImageRotationAnimation])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.graphics.opengles.OpenGLUtil [OpenGLUtil])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (import org.allbinary.media.image.ImageCopyUtil [ImageCopyUtil])
    (setv imageCopyUtil (ImageCopyUtil.getInstance))
    (setv canvasImage (self.getCanvasImage))
    (setv scaledImage (self.animationFactoryImageScaleUtil.createImage canvasImage self.animationFactoryInitializationVisitor.width self.animationFactoryInitializationVisitor.height self.scaleProperties.scaleWidth self.scaleProperties.scaleHeight))
    (setv openGLUtil (OpenGLUtil.getInstance))
    (setv scaledImage (openGLUtil.addImage scaledImage))
    (setv copyOfScaledImage (imageCopyUtil.createImageForRotation scaledImage))
    (if (or (!= self.animationFactoryInitializationVisitor.dx 0) (!= self.animationFactoryInitializationVisitor.dy 0))
      (do
        (self.animationFactoryImageScaleUtil.processAdjust self)
        (return (AllBinaryAdjustedJ2SEImageRotationAnimation scaledImage copyOfScaledImage (AngleInfo.getInstance self.angleIncrementP) (. (AngleFactory.getInstance) TOTAL_ANGLE) self.animationFactoryInitializationVisitor.dx self.animationFactoryInitializationVisitor.dy (self.animationBehaviorFactory.getOrCreateInstance))))
      (return (AllBinaryJ2SEImageRotationAnimation scaledImage copyOfScaledImage (AngleInfo.getInstance self.angleIncrementP) (. (AngleFactory.getInstance) TOTAL_ANGLE) (self.animationBehaviorFactory.getOrCreateInstance))))
    None)
  (defn getAngleIncrement [self]
    (return self.angleIncrementP)))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
; from org.allbinary.graphics.opengles.OpenGLUtil import OpenGLUtil
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil
; from org.allbinary.math.AngleFactory import AngleFactory
; from org.allbinary.math.AngleInfo import AngleInfo
; from org.allbinary.media.image.ImageCopyUtil import ImageCopyUtil

