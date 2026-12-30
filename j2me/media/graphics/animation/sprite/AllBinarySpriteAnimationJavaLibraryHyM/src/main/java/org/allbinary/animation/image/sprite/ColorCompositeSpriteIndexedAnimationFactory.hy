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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface [ProceduralAnimationInterfaceFactoryInterface])
(import org.allbinary.animation.image.BaseImageAnimationFactory [BaseImageAnimationFactory])
(defclass [java_inherited_overloads] ColorCompositeSpriteIndexedAnimationFactory [#* (java_bases BaseImageAnimationFactory ProceduralAnimationInterfaceFactoryInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "animationFactorySpriteScaleUtil" None))
    (. (vars self) (setdefault "basicColorArray" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil [AnimationFactorySpriteScaleUtil])
    (setv self.animationFactorySpriteScaleUtil (AnimationFactorySpriteScaleUtil.getInstance))
    (when (not-in "basicColorArray" (vars self))
      (setv self.basicColorArray None))
    None)
  (defn __init__ [self #^ Image image #^ (get list BasicColor) basicColorArray #^ int width #^ int height #^ AnimationBehaviorFactory animationBehaviorFactory]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (. (super) (__init__ image (PrimitiveIntUtil.getArrayInstance) width height 0 0 animationBehaviorFactory))
    (__class__._init_fields self)
    (setv self.basicColorArray basicColorArray)
    None)
  (defn getInstance [self #^ int instanceId]
    (import org.allbinary.animation.image.sprite.SpriteIndexedAnimation [SpriteIndexedAnimation])
    (import javax.microedition.lcdui.game.Sprite [Sprite])
    (import org.allbinary.animation.Animation [Animation])
    (setv sprite (self.animationFactorySpriteScaleUtil.createImage (self.getImage) self.animationFactoryInitializationVisitor.width self.animationFactoryInitializationVisitor.height self.scaleProperties.scaleWidth self.scaleProperties.scaleHeight))
    (return (SpriteIndexedAnimation sprite (self.getImage) self.basicColorArray (self.animationBehaviorFactory.getOrCreateInstance))))
  (defn getInstanceAnimation [self #^ Animation animationInterface]
    (import org.allbinary.animation.Animation [Animation])
    (return (self.getInstance 0))))

; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.game.Sprite import Sprite
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil import AnimationFactorySpriteScaleUtil
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil

