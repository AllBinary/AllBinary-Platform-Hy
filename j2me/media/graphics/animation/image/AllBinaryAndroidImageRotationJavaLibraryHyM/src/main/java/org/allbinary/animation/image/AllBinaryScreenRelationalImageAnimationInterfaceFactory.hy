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
(defclass [java_inherited_overloads] AllBinaryScreenRelationalImageAnimationInterfaceFactory [BaseImageAnimationFactory]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "lastImage" None))
    None)
  (defn _init_fields [self]
    (import javax.microedition.lcdui.NullImage [NullImage])
    (setv self.lastImage NullImage.NULL_IMAGE)
    None)
  (defn __init__ [self #^ Image image #^ AnimationBehaviorFactory animationBehaviorFactory]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.NullImage [NullImage])
    (import org.allbinary.image.GameFeatureImageCacheFactory [GameFeatureImageCacheFactory])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.graphics.displayable.ScreenRelationalUtil [ScreenRelationalUtil])
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (import org.allbinary.media.image.ImageScaleUtil [ImageScaleUtil])
    (import org.microemu.android.device.AndroidImageInterface [AndroidImageInterface])
    (. (super) (__init__ image (PrimitiveIntUtil.getArrayInstance) 0 0 0 0 animationBehaviorFactory))
    (__class__._init_fields self)
    (when (is-not self.lastImage NullImage.NULL_IMAGE)
      (setv androidImageInterface self.lastImage)
      (. (androidImageInterface.getBitmap) (recycle)))
    (setv scale (. (ScreenRelationalUtil.getInstance) (getScaleImage image)))
    (setv self.lastImage (. (ImageScaleUtil.getInstance) (createImage (GameFeatureImageCacheFactory.getInstance) (self.getImage) scale scale False)))
    None)
  (defn getInstance [self #^ int instanceId]
    (import org.allbinary.animation.image.ImageAnimation [ImageAnimation])
    (import org.allbinary.animation.Animation [Animation])
    (return (ImageAnimation self.lastImage (self.animationBehaviorFactory.getOrCreateInstance)))))

; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.NullImage import NullImage
; from org.allbinary.image.GameFeatureImageCacheFactory import GameFeatureImageCacheFactory
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
; from org.allbinary.graphics.displayable.ScreenRelationalUtil import ScreenRelationalUtil
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil
; from org.allbinary.media.image.ImageScaleUtil import ImageScaleUtil
; from org.microemu.android.device.AndroidImageInterface import AndroidImageInterface

