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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface [ProceduralAnimationInterfaceFactoryInterface])
(import org.allbinary.animation.image.BaseImageAnimationFactory [BaseImageAnimationFactory])
(defclass [java_inherited_overloads] SpriteIndexedAnimationFactory [#* (java_bases BaseImageAnimationFactory ProceduralAnimationInterfaceFactoryInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "animationFactorySpriteScaleUtil" None))
    (. (vars self) (setdefault "basicColorArray" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorUtil [BasicColorUtil])
    (import org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil [AnimationFactorySpriteScaleUtil])
    (setv self.animationFactorySpriteScaleUtil (AnimationFactorySpriteScaleUtil.getInstance))
    (setv self.basicColorArray (. (BasicColorUtil.getInstance) ZERO_ARRAY))
    None)
  (defn [staticmethod] createCWHDXY [image basicColorArray width height dx dy animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (return (SpriteIndexedAnimationFactory image basicColorArray (PrimitiveIntUtil.getArrayInstance) width height dx dy animationBehaviorFactory)))
  (defn [staticmethod] createCWH [image basicColorArray width height animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (setv spriteIndexedAnimationFactory (SpriteIndexedAnimationFactory image basicColorArray (PrimitiveIntUtil.getArrayInstance) width height 0 0 animationBehaviorFactory))
    (spriteIndexedAnimationFactory.initHWH)
    (return spriteIndexedAnimationFactory))
  (defn [staticmethod] createWH [image width height animationBehaviorFactory]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.graphics.color.BasicColorUtil [BasicColorUtil])
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (return (SpriteIndexedAnimationFactory image (. (BasicColorUtil.getInstance) ZERO_ARRAY) (PrimitiveIntUtil.getArrayInstance) width height 0 0 animationBehaviorFactory)))
  (defn __init__ [self image basicColorArray sequenceArray width height dx dy animationBehaviorFactory]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ image sequenceArray width height dx dy animationBehaviorFactory))
    (__class__._init_fields self)
    (setv self.basicColorArray basicColorArray)
    None)
  (defn initHWH [self]
    (import org.allbinary.AndroidUtil [AndroidUtil])
    (setv self.animationFactoryInitializationVisitor.dx (>> (- self.animationFactoryInitializationVisitor.width) 2))
    (setv self.animationFactoryInitializationVisitor.dy (>> (- self.animationFactoryInitializationVisitor.height) 2))
    (when (java_predicate AndroidUtil "isAndroid")
      (+= self.animationFactoryInitializationVisitor.dx 3))
    None)
  (defn getInstance [self instanceId]
    (import org.allbinary.animation.image.sprite.SpriteIndexedAnimation [SpriteIndexedAnimation])
    (import org.allbinary.animation.image.sprite.AdjustedSpriteIndexedAnimation [AdjustedSpriteIndexedAnimation])
    (import javax.microedition.lcdui.game.Sprite [Sprite])
    (import org.allbinary.animation.Animation [Animation])
    (setv sprite (self.animationFactorySpriteScaleUtil.createImage (self.getImage) self.animationFactoryInitializationVisitor.width self.animationFactoryInitializationVisitor.height self.scaleProperties.scaleWidth self.scaleProperties.scaleHeight))
    (if (or (!= self.animationFactoryInitializationVisitor.dx 0) (!= self.animationFactoryInitializationVisitor.dy 0))
      (return (AdjustedSpriteIndexedAnimation sprite (self.getImage) self.basicColorArray self.animationFactoryInitializationVisitor.dx self.animationFactoryInitializationVisitor.dy (self.animationBehaviorFactory.getOrCreateInstance)))
      (return (SpriteIndexedAnimation sprite (self.getImage) self.basicColorArray (self.animationBehaviorFactory.getOrCreateInstance))))
    None)
  (defn getInstanceAnimation [self animationInterface]
    (import org.allbinary.animation.Animation [Animation])
    (return (self.getInstance 0))))

; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.game.Sprite import Sprite
; from org.allbinary.AndroidUtil import AndroidUtil
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
; from org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil import AnimationFactorySpriteScaleUtil
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil

