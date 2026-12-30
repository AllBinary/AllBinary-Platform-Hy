; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
(import java.lang.JavaRuntimeStatic [java_new_inner])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.animation.RotationAnimation [RotationAnimation])
(defclass [java_inherited_overloads] LazyImageRotationAnimation [RotationAnimation]
  (setv #^ str SET_REAL_ANIMATION "setRealAnimation")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "layoutIndex" 0))
    (. (vars self) (setdefault "instanceId" 0))
    (. (vars self) (setdefault "animationInterfaceFactoryInterface" None))
    (. (vars self) (setdefault "NULL_INDEX_ANIMATION" None))
    (. (vars self) (setdefault "animation" None))
    (. (vars self) (setdefault "scaleProperties" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "layoutIndex" (vars self))
      (setv self.layoutIndex 0))
    (when (not-in "instanceId" (vars self))
      (setv self.instanceId 0))
    (when (not-in "animationInterfaceFactoryInterface" (vars self))
      (setv self.animationInterfaceFactoryInterface None))
    (when (not-in "NULL_INDEX_ANIMATION" (vars self))
      (setv self.NULL_INDEX_ANIMATION None))
    (when (not-in "animation" (vars self))
      (setv self.animation None))
    (setv self.scaleProperties ScaleProperties.instance)
    None)
  (defn __init__ [self #^ int layoutIndex #^ int instanceId #^ ScaleProperties scaleProperties #^ BaseImageAnimationFactory animationInterfaceFactoryInterface #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
    (import org.allbinary.animation.NullRotationAnimationFactory [NullRotationAnimationFactory])
    (import org.allbinary.image.ImageCache [ImageCache])
    (import org.allbinary.image.ImageCacheFactory [ImageCacheFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (. (super) (__init__ (AngleInfo.getInstance (. (AngleFactory.getInstance) QUARTER_TOTAL_ANGLE)) (CircularIndexUtil.createInstance 4) animationBehavior))
    (__class__._init_fields self)
    (setv self.layoutIndex layoutIndex)
    (setv self.instanceId instanceId)
    (setv self.animationInterfaceFactoryInterface animationInterfaceFactoryInterface)
    (setv imageCache (ImageCacheFactory.getInstance))
    (imageCache.add self)
    (setv self.scaleProperties scaleProperties)
    (setv self.NULL_INDEX_ANIMATION (. (NullRotationAnimationFactory.getFactoryInstance) (getInstance 0)))
    (defclass [java_inherited_overloads] ActualRotationAnimation [RotationAnimation]
      (defn _java_defaults [self]
        (. (vars self) (setdefault "lazyImageRotationAnimation" None))
        (. (vars self) (setdefault "index" 0))
        None)
      (defn _init_fields [self]
        (when (not-in "lazyImageRotationAnimation" (vars self))
          (setv self.lazyImageRotationAnimation None))
        (when (not-in "index" (vars self))
          (setv self.index 0))
        None)
      (defn __init__ [self #^ LazyImageRotationAnimation lazyImageRotationAnimation]
        (__class__._java_defaults self)
        (import org.allbinary.math.AngleFactory [AngleFactory])
        (import org.allbinary.math.AngleInfo [AngleInfo])
        (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
        (. (super) (__init__ (AngleInfo.getInstance (. (AngleFactory.getInstance) QUARTER_TOTAL_ANGLE)) (CircularIndexUtil.createInstance 4) animationBehavior))
        (__class__._init_fields self)
        (setv self.lazyImageRotationAnimation lazyImageRotationAnimation)
        None)
      (defn setFrame [self #^ int index]
        (setv self.index index)
        None)
      (defn getFrame [self]
        (return self.index))
      (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
        (import javax.microedition.lcdui.Graphics [Graphics])
        (import org.allbinary.image.ImageCacheFactory [ImageCacheFactory])
        (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
        (try
          (. (ImageCacheFactory.getInstance) (insertFirst self._java_outer))
          (setv self.lazyImageRotationAnimation.animation self.lazyImageRotationAnimation.NULL_INDEX_ANIMATION)
          (except [e Exception]
            (setv logUtil (LogUtil.getInstance))
            (logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e)))
        None)
      (defn paintThreedXYZ [self #^ Graphics graphics #^ int x #^ int y #^ int z]
        (import javax.microedition.lcdui.Graphics [Graphics])
        (import org.allbinary.image.ImageCacheFactory [ImageCacheFactory])
        (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
        (try
          (. (ImageCacheFactory.getInstance) (insertFirst self._java_outer))
          (setv self.lazyImageRotationAnimation.animation self.lazyImageRotationAnimation.NULL_INDEX_ANIMATION)
          (except [e Exception]
            (setv logUtil (LogUtil.getInstance))
            (logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e)))
        None))
    (setv self.animation (java_new_inner self ActualRotationAnimation self))
    None)
  (defn setRealAnimation [self]
    (import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
    (try
      (setv animation self.animation)
      (self.animationInterfaceFactoryInterface.setInitialScale self.scaleProperties)
      (setv self.animation (self.animationInterfaceFactoryInterface.getInstance self.instanceId))
      (self.animation.setState animation)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self LazyImageRotationAnimation.SET_REAL_ANIMATION e)))
    None)
  (defn setScale [self #^ float scaleX #^ float scaleY]
    (self.animation.setScale scaleX scaleY)
    None)
  (defn getAnimationBehavior [self]
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (return (self.animation.getAnimationBehavior)))
  (defn set [self #^ GL gl]
    (import javax.microedition.khronos.opengles.GL [GL])
    (self.animation.set gl)
    None)
  (defn setAlpha [self #^ int alpha]
    (self.animation.setAlpha alpha)
    None)
  (defn setDx [self #^ int dx]
    (self.animation.setDx dx)
    None)
  (defn setDy [self #^ int dy]
    (self.animation.setDy dy)
    None)
  (defn setMaxScale [self #^ float maxScaleX #^ float maxScaleY]
    (self.animation.setMaxScale maxScaleX maxScaleY)
    None)
  (defn nextRotation [self]
    (setv rotationAnimation self.animation)
    (rotationAnimation.nextRotation)
    None)
  (defn previousRotation [self]
    (setv rotationAnimation self.animation)
    (rotationAnimation.previousRotation)
    None)
  (defn nextRotationX [self]
    (setv rotationAnimation self.animation)
    (rotationAnimation.nextRotationX)
    None)
  (defn previousRotationX [self]
    (setv rotationAnimation self.animation)
    (rotationAnimation.previousRotationX)
    None)
  (defn nextRotationZ [self]
    (setv rotationAnimation self.animation)
    (rotationAnimation.nextRotationZ)
    None)
  (defn previousRotationZ [self]
    (setv rotationAnimation self.animation)
    (rotationAnimation.previousRotationZ)
    None)
  (defn changeBasicColor [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (self.animation.changeBasicColor basicColor)
    None)
  (defn getBasicColorP [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return (self.animation.getBasicColorP)))
  (defn getChangeBasicColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return (self.animation.getChangeBasicColor)))
  (defn getChangeColor [self]
    (return (self.animation.getChangeColor)))
  (defn getColor [self]
    (return (self.animation.getColor)))
  (defn getDx [self]
    (return (self.animation.getDx)))
  (defn getDy [self]
    (return (self.animation.getDy)))
  (defn isThreed [self]
    (return (java_predicate self.animation "isThreed")))
  (defn nextFrame [self]
    (self.animation.nextFrame)
    None)
  (defn reset [self]
    (self.animation.reset)
    None)
  (defn setFrame [self #^ int index]
    (self.animation.setFrame index)
    None)
  (defn getFrame [self]
    (return (self.animation.getFrame)))
  (defn getAnimationSize [self]
    (return (self.animation.getAnimationSize)))
  (defn getSize [self]
    (return (self.animation.getSize)))
  (defn previousFrame [self]
    (self.animation.previousFrame)
    None)
  (defn isLastFrame [self]
    (return (java_predicate self.animation "isLastFrame")))
  (defn setSequence [self #^ (get list int) sequence]
    (self.animation.setSequence sequence)
    None)
  (defn getSequence [self]
    (return (self.animation.getSequence)))
  (defn getWidth [self]
    (return (self.animation.getWidth)))
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (try
      (self.animation.paintXY graphics x y)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e)))
    None)
  (defn paintThreedXYZ [self #^ Graphics graphics #^ int x #^ int y #^ int z]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (try
      (self.animation.paintThreedXYZ graphics x y z)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e)))
    None)
  (defn toString [self]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv commonSeps (CommonSeps.getInstance))
    (setv image (self.animationInterfaceFactoryInterface.getImage))
    (return (str (. (StringMaker) (append (java_super_call (super) "toString")) (append commonSeps.SPACE) (append (image.getName)) (append commonSeps.SPACE) (appendint (int (image.getWidth))) (append commonSeps.SPACE) (appendint (int (image.getHeight)))))))
  (defn __str__ [self]
    (return (self.toString))))

; from javax.microedition.khronos.opengles.GL import GL
; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.animation.IndexedAnimation import IndexedAnimation
; from org.allbinary.animation.NullRotationAnimationFactory import NullRotationAnimationFactory
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.image.ImageCache import ImageCache
; from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.math.AngleFactory import AngleFactory
; from org.allbinary.math.AngleInfo import AngleInfo
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.media.ScaleProperties import ScaleProperties
; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil

