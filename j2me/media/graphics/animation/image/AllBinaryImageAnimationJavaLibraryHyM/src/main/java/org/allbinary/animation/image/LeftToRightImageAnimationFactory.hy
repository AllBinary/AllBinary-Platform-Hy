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
(defclass [java_inherited_overloads] LeftToRightImageAnimationFactory [BaseImageAnimationFactory]
  (defn __init__ [self #^ Image image #^ (get list int) sequenceArray #^ int dx #^ int dy #^ AnimationBehaviorFactory animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (. (super) (__init__ image sequenceArray (image.getWidth) (image.getHeight) dx dy animationBehaviorFactory))
    None)
  (defn getInstance [self #^ int instanceId]
    (import org.allbinary.animation.image.LeftToRightImageAnimation [LeftToRightImageAnimation])
    (import org.allbinary.animation.image.AdjustedLeftToRightImageAnimation [AdjustedLeftToRightImageAnimation])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.Animation [Animation])
    (setv scaledImage (self.animationFactoryImageScaleUtil.createImage (self.getImage) self.animationFactoryInitializationVisitor.width self.animationFactoryInitializationVisitor.height self.scaleProperties.scaleWidth self.scaleProperties.scaleHeight))
    (if (or (!= self.animationFactoryInitializationVisitor.dx 0) (!= self.animationFactoryInitializationVisitor.dy 0))
      (do
        (self.animationFactoryImageScaleUtil.processAdjust self)
        (return (AdjustedLeftToRightImageAnimation scaledImage (self.getSequenceArray) self.animationFactoryInitializationVisitor.dx self.animationFactoryInitializationVisitor.dy (self.animationBehaviorFactory.getOrCreateInstance))))
      (return (LeftToRightImageAnimation scaledImage (self.getSequenceArray) (self.animationBehaviorFactory.getOrCreateInstance))))
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory

