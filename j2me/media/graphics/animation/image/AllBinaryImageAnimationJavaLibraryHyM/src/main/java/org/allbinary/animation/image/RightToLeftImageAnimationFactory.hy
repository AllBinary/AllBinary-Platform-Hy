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
(import org.allbinary.animation.image.BaseImageAnimationFactory [BaseImageAnimationFactory])
(defclass [java_inherited_overloads] RightToLeftImageAnimationFactory [BaseImageAnimationFactory]
  (defn __init__ [self image dx dy animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (. (super) (__init__ image (PrimitiveIntUtil.getArrayInstance) (image.getWidth) (image.getHeight) dx dy animationBehaviorFactory))
    None)
  (defn getInstance [self instanceId]
    (import org.allbinary.animation.image.RightToLeftImageAnimation [RightToLeftImageAnimation])
    (import org.allbinary.animation.image.AdjustedRightToLeftImageAnimation [AdjustedRightToLeftImageAnimation])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.Animation [Animation])
    (setv scaledImage (self.animationFactoryImageScaleUtil.createImage (self.getImage) self.animationFactoryInitializationVisitor.width self.animationFactoryInitializationVisitor.height self.scaleProperties.scaleWidth self.scaleProperties.scaleHeight))
    (if (or (!= self.animationFactoryInitializationVisitor.dx 0) (!= self.animationFactoryInitializationVisitor.dy 0))
      (do
        (self.animationFactoryImageScaleUtil.processAdjust self)
        (return (AdjustedRightToLeftImageAnimation scaledImage self.animationFactoryInitializationVisitor.dx self.animationFactoryInitializationVisitor.dy (self.animationBehaviorFactory.getOrCreateInstance))))
      (return (RightToLeftImageAnimation scaledImage (self.animationBehaviorFactory.getOrCreateInstance))))
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil

