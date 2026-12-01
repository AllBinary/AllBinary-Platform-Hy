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
; package org.allbinary.animation.image.sprite
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface [ProceduralAnimationInterfaceFactoryInterface])
(import org.allbinary.animation.image.BaseImageAnimationFactory [BaseImageAnimationFactory])
(defclass [java_inherited_overloads] AllBinarySpriteRotationAnimationFactory [#* (java_bases BaseImageAnimationFactory ProceduralAnimationInterfaceFactoryInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "animationFactorySpriteScaleUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil [AnimationFactorySpriteScaleUtil])
    (setv self.animationFactorySpriteScaleUtil (AnimationFactorySpriteScaleUtil.getInstance))
    None)
  (defn [staticmethod] createWHDY [image dx dy animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (setv spriteRotationAnimationFactory (AllBinarySpriteRotationAnimationFactory image (PrimitiveIntUtil.getArrayInstance) (>> (image.getHeight) 2) (>> (image.getHeight) 2) 0 0 animationBehaviorFactory))
    (spriteRotationAnimationFactory.initWH dx dy)
    (return spriteRotationAnimationFactory))
  (defn [staticmethod] createWH [image animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (return (AllBinarySpriteRotationAnimationFactory.createWHDY image 0 0 animationBehaviorFactory)))
  (defn [staticmethod] createDXY [image dx dy animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (setv spriteRotationAnimationFactory (AllBinarySpriteRotationAnimationFactory image (PrimitiveIntUtil.getArrayInstance) (image.getHeight) (image.getHeight) 0 0 animationBehaviorFactory))
    (spriteRotationAnimationFactory.init dx dy)
    (return spriteRotationAnimationFactory))
  (defn [staticmethod] createDXYQ [image dx dy animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (setv spriteRotationAnimationFactory (AllBinarySpriteRotationAnimationFactory image (PrimitiveIntUtil.getArrayInstance) (>> (image.getHeight) 2) (>> (image.getHeight) 2) 0 0 animationBehaviorFactory))
    (spriteRotationAnimationFactory.init dx dy)
    (return spriteRotationAnimationFactory))
  (defn [staticmethod] createQ [image animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (return (AllBinarySpriteRotationAnimationFactory image (PrimitiveIntUtil.getArrayInstance) (>> (image.getHeight) 2) (>> (image.getHeight) 2) 0 0 animationBehaviorFactory)))
  (defn [staticmethod] createWHF [image animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (return (AllBinarySpriteRotationAnimationFactory image (PrimitiveIntUtil.getArrayInstance) (image.getHeight) (image.getHeight) 0 0 animationBehaviorFactory)))
  (defn __init__ [self image sequenceArray width height dx dy animationBehaviorFactory]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (. (super) (__init__ image sequenceArray width height dx dy animationBehaviorFactory))
    (__class__._init_fields self)
    (when (= animationBehaviorFactory (AnimationBehaviorFactory.getInstance))
      (ForcedLogUtil.log "Using default AnimationBehaviorFactory with IndexedAnimationFactory" self))
    None)
  (defn init [self dx dy]
    (setv self.animationFactoryInitializationVisitor.dx dx)
    (setv self.animationFactoryInitializationVisitor.dy dy)
    None)
  (defn initWH [self dx dy]
    (self.init dx dy)
    (+= self.animationFactoryInitializationVisitor.dx (java_divide (- self.animationFactoryInitializationVisitor.width) 5))
    (+= self.animationFactoryInitializationVisitor.dy (java_divide (- self.animationFactoryInitializationVisitor.height) 5))
    None)
  (defn getInstance [self instanceId]
    (import org.allbinary.animation.image.sprite.AllBinarySpriteRotationAnimation [AllBinarySpriteRotationAnimation])
    (import org.allbinary.animation.image.sprite.AllBinaryAdjustedSpriteRotationAnimation [AllBinaryAdjustedSpriteRotationAnimation])
    (import javax.microedition.lcdui.game.Sprite [Sprite])
    (import org.allbinary.animation.Animation [Animation])
    (setv sprite (self.animationFactorySpriteScaleUtil.createImage (self.getImage) self.animationFactoryInitializationVisitor.width self.animationFactoryInitializationVisitor.height self.scaleProperties.scaleWidth self.scaleProperties.scaleHeight))
    (if (or (!= self.animationFactoryInitializationVisitor.dx 0) (!= self.animationFactoryInitializationVisitor.dy 0))
      (return (AllBinaryAdjustedSpriteRotationAnimation sprite (self.getImage) self.animationFactoryInitializationVisitor.dx self.animationFactoryInitializationVisitor.dy (self.animationBehaviorFactory.getOrCreateInstance)))
      (return (AllBinarySpriteRotationAnimation sprite (self.getImage) (self.animationBehaviorFactory.getOrCreateInstance))))
    None)
  (defn getInstanceAnimation [self animationInterface]
    (import org.allbinary.animation.Animation [Animation])
    (return (self.getInstance 0))))

; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.game.Sprite import Sprite
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
; from org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil import AnimationFactorySpriteScaleUtil
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil

