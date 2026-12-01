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
(import org.allbinary.animation.image.BaseImageAnimationFactory [BaseImageAnimationFactory])
(defclass [java_inherited_overloads] OneRowSpriteIndexedAnimationFactory [BaseImageAnimationFactory]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "animationFactorySpriteScaleUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil [AnimationFactorySpriteScaleUtil])
    (setv self.animationFactorySpriteScaleUtil (AnimationFactorySpriteScaleUtil.getInstance))
    None)
  (defn [staticmethod] createFactoryDX [image dx animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (setv oneRowSpriteIndexedAnimationFactory (OneRowSpriteIndexedAnimationFactory image (PrimitiveIntUtil.getArrayInstance) (image.getHeight) (image.getHeight) 0 0 animationBehaviorFactory))
    (oneRowSpriteIndexedAnimationFactory.initW dx)
    (return oneRowSpriteIndexedAnimationFactory))
  (defn [staticmethod] createFactoryDXY [image dx dy animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (setv oneRowSpriteIndexedAnimationFactory (OneRowSpriteIndexedAnimationFactory image (PrimitiveIntUtil.getArrayInstance) (image.getHeight) (image.getHeight) 0 0 animationBehaviorFactory))
    (oneRowSpriteIndexedAnimationFactory.init dx dy)
    (return oneRowSpriteIndexedAnimationFactory))
  (defn [staticmethod] createFactoryWH [image width height animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (return (OneRowSpriteIndexedAnimationFactory image (PrimitiveIntUtil.getArrayInstance) width height 0 0 animationBehaviorFactory)))
  (defn [staticmethod] createFactory [image animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (return (OneRowSpriteIndexedAnimationFactory image (PrimitiveIntUtil.getArrayInstance) (image.getHeight) (image.getHeight) 0 0 animationBehaviorFactory)))
  (defn __init__ [self image sequenceArray width height dx dy animationBehaviorFactory]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (. (super) (__init__ image sequenceArray width height dx dy animationBehaviorFactory))
    (__class__._init_fields self)
    None)
  (defn init [self dx dy]
    (setv self.animationFactoryInitializationVisitor.dx dx)
    (setv self.animationFactoryInitializationVisitor.dy dy)
    None)
  (defn initW [self dx]
    (self.init dx 0)
    (+= self.animationFactoryInitializationVisitor.dx (>> (- self.animationFactoryInitializationVisitor.width) 2))
    None)
  (defn getInstance [self instanceId]
    (import org.allbinary.animation.image.sprite.SpriteIndexedAnimation [SpriteIndexedAnimation])
    (import org.allbinary.animation.image.sprite.AdjustedSpriteIndexedAnimation [AdjustedSpriteIndexedAnimation])
    (import javax.microedition.lcdui.game.Sprite [Sprite])
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.graphics.color.BasicColorUtil [BasicColorUtil])
    (setv sprite (self.animationFactorySpriteScaleUtil.createImage (self.getImage) self.animationFactoryInitializationVisitor.width self.animationFactoryInitializationVisitor.height self.scaleProperties.scaleWidth self.scaleProperties.scaleHeight))
    (if (or (!= self.animationFactoryInitializationVisitor.dx 0) (!= self.animationFactoryInitializationVisitor.dy 0))
      (return (AdjustedSpriteIndexedAnimation sprite (self.getImage) (. (BasicColorUtil.getInstance) ZERO_ARRAY) self.animationFactoryInitializationVisitor.dx self.animationFactoryInitializationVisitor.dy (self.animationBehaviorFactory.getOrCreateInstance)))
      (return (SpriteIndexedAnimation sprite (self.getImage) (. (BasicColorUtil.getInstance) ZERO_ARRAY) (self.animationBehaviorFactory.getOrCreateInstance))))
    None))

; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.game.Sprite import Sprite
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
; from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
; from org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil import AnimationFactorySpriteScaleUtil
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil

