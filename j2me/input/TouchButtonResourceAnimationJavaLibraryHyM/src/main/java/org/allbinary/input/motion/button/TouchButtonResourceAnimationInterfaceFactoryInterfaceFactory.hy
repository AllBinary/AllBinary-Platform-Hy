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
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.animation.resource.BaseResourceAnimationInterfaceFactoryInterfaceFactory [BaseResourceAnimationInterfaceFactoryInterfaceFactory])
(defclass [java_inherited_overloads] TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory [BaseResourceAnimationInterfaceFactoryInterfaceFactory]
  (defn [staticmethod] createFactory []
    (return (TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory "TouchButton Animations")))
  (defn __init__ [self #^ str name]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (. (super) (__init__ name (. (StdUtil.getInstance) (createHashtable)) (. (StdUtil.getInstance) (createHashtable)) (. (StdUtil.getInstance) (createHashtable))))
    None)
  (defn init [self #^ int level]
    (import org.allbinary.image.ImageCacheFactory [ImageCacheFactory])
    (self.initImageCache (ImageCacheFactory.getInstance) level)
    None)
  (defn initImageCache [self #^ ImageCache imageCache #^ int level]
    (import org.allbinary.input.motion.button.TouchButtonBlankResource [TouchButtonBlankResource])
    (import org.allbinary.input.motion.button.TouchButtonGenericActionResource [TouchButtonGenericActionResource])
    (import org.allbinary.input.motion.button.TouchButtonStartResource [TouchButtonStartResource])
    (import org.allbinary.input.motion.button.TouchButtonUpResource [TouchButtonUpResource])
    (import org.allbinary.input.motion.button.TouchButtonDownResource [TouchButtonDownResource])
    (import org.allbinary.input.motion.button.TouchButtonTurnLeftResource [TouchButtonTurnLeftResource])
    (import org.allbinary.input.motion.button.TouchButtonTurnRightResource [TouchButtonTurnRightResource])
    (import org.allbinary.input.motion.button.TouchButtonStrafeLeftResource [TouchButtonStrafeLeftResource])
    (import org.allbinary.input.motion.button.TouchButtonStrafeRightResource [TouchButtonStrafeRightResource])
    (import org.allbinary.input.motion.button.TouchButtonStartResource [TouchButtonStartResource])
    (import org.allbinary.input.motion.button.TouchButtonStartResource [TouchButtonStartResource])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (import org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory [OneRowSpriteIndexedAnimationFactory])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.image.ImageCache [ImageCache])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.os.OperatingSystemFactory [OperatingSystemFactory])
    (import org.allbinary.media.image.ImageCompleteUtil [ImageCompleteUtil])
    (when (java_predicate self "isInitialized")
      (return))
    (setv portion 140)
    (setv loadingString (str (. (StringMaker) (append (str self)) (append " Loading: "))))
    (setv index 0)
    (setv progressCanvas (ProgressCanvasFactory.getInstance))
    (progressCanvas.addPortion portion loadingString (if (< index 1073741823) (- (setx index (+ index 1)) 1) (if (!= index 2147483647) (- (setx index (+ index 1)) 1) (+ (setx index (- 2147483648)) 4294967295))))
    (setv touchButtonBlankResource (TouchButtonBlankResource.getInstance))
    (setv touchButtonGenericActionResource (TouchButtonGenericActionResource.getInstance))
    (setv touchButtonStartResource (TouchButtonStartResource.getInstance))
    (setv touchButtonUpResource (TouchButtonUpResource.getInstance))
    (setv touchButtonDownResource (TouchButtonDownResource.getInstance))
    (setv touchButtonTurnLeftResource (TouchButtonTurnLeftResource.getInstance))
    (setv touchButtonTurnRightResource (TouchButtonTurnRightResource.getInstance))
    (setv touchButtonStrafeLeftResource (TouchButtonStrafeLeftResource.getInstance))
    (setv touchButtonStrafeRightResource (TouchButtonStrafeRightResource.getInstance))
    (setv touchButtonBlankResourceImage (imageCache.getWithKey touchButtonBlankResource.RESOURCE))
    (setv touchButtonGenericActionResourceImage (imageCache.getWithKey touchButtonGenericActionResource.RESOURCE))
    (setv touchButtonStartResourceImage (imageCache.getWithKey touchButtonStartResource.RESOURCE))
    (setv touchButtonUpResourceImage (imageCache.getWithKey touchButtonUpResource.RESOURCE))
    (setv touchButtonDownResourceImage (imageCache.getWithKey touchButtonDownResource.RESOURCE))
    (setv touchButtonTurnLeftResourceImage (imageCache.getWithKey touchButtonTurnLeftResource.RESOURCE))
    (setv touchButtonTurnRightResourceImage (imageCache.getWithKey touchButtonTurnRightResource.RESOURCE))
    (setv touchButtonStrafeLeftResourceImage (imageCache.getWithKey touchButtonStrafeLeftResource.RESOURCE))
    (setv touchButtonStrafeRightResourceImage (imageCache.getWithKey touchButtonStrafeRightResource.RESOURCE))
    (setv nullAnimationFactory (NullAnimationFactory.getFactoryInstance))
    (when (java_predicate (. (OperatingSystemFactory.getInstance) (getOperatingSystemInstance)) "isOverScan")
      (imageCache.getWithKey (. (TouchButtonStartResource.getInstance) HINT)))
    (progressCanvas.addPortion portion loadingString (if (< index 1073741823) (- (setx index (+ index 1)) 1) (if (!= index 2147483647) (- (setx index (+ index 1)) 1) (+ (setx index (- 2147483648)) 4294967295))))
    (setv imageCompleteUtil (ImageCompleteUtil.getInstance))
    (progressCanvas.addPortion portion loadingString (if (< index 1073741823) (- (setx index (+ index 1)) 1) (if (!= index 2147483647) (- (setx index (+ index 1)) 1) (+ (setx index (- 2147483648)) 4294967295))))
    (imageCompleteUtil.waitForImage touchButtonBlankResourceImage touchButtonBlankResource.RESOURCE)
    (self.add touchButtonBlankResource.RESOURCE (OneRowSpriteIndexedAnimationFactory.createFactory touchButtonBlankResourceImage (AnimationBehaviorFactory.getInstance)))
    (self.add touchButtonBlankResource.HINT nullAnimationFactory)
    (progressCanvas.addPortion portion loadingString (if (< index 1073741823) (- (setx index (+ index 1)) 1) (if (!= index 2147483647) (- (setx index (+ index 1)) 1) (+ (setx index (- 2147483648)) 4294967295))))
    (imageCompleteUtil.waitForImage touchButtonGenericActionResourceImage touchButtonGenericActionResource.RESOURCE)
    (self.add touchButtonGenericActionResource.RESOURCE (OneRowSpriteIndexedAnimationFactory.createFactory touchButtonGenericActionResourceImage (AnimationBehaviorFactory.getInstance)))
    (self.add touchButtonGenericActionResource.HINT nullAnimationFactory)
    (progressCanvas.addPortion portion loadingString (if (< index 1073741823) (- (setx index (+ index 1)) 1) (if (!= index 2147483647) (- (setx index (+ index 1)) 1) (+ (setx index (- 2147483648)) 4294967295))))
    (imageCompleteUtil.waitForImage touchButtonStartResourceImage touchButtonStartResource.RESOURCE)
    (self.add touchButtonStartResource.RESOURCE (OneRowSpriteIndexedAnimationFactory.createFactory touchButtonStartResourceImage (AnimationBehaviorFactory.getInstance)))
    (progressCanvas.addPortion portion loadingString (if (< index 1073741823) (- (setx index (+ index 1)) 1) (if (!= index 2147483647) (- (setx index (+ index 1)) 1) (+ (setx index (- 2147483648)) 4294967295))))
    (imageCompleteUtil.waitForImage touchButtonUpResourceImage touchButtonUpResource.RESOURCE)
    (self.add touchButtonUpResource.RESOURCE (OneRowSpriteIndexedAnimationFactory.createFactory touchButtonUpResourceImage (AnimationBehaviorFactory.getInstance)))
    (self.add touchButtonUpResource.HINT nullAnimationFactory)
    (progressCanvas.addPortion portion loadingString (if (< index 1073741823) (- (setx index (+ index 1)) 1) (if (!= index 2147483647) (- (setx index (+ index 1)) 1) (+ (setx index (- 2147483648)) 4294967295))))
    (imageCompleteUtil.waitForImage touchButtonDownResourceImage touchButtonDownResource.RESOURCE)
    (self.add touchButtonDownResource.RESOURCE (OneRowSpriteIndexedAnimationFactory.createFactory touchButtonDownResourceImage (AnimationBehaviorFactory.getInstance)))
    (self.add touchButtonDownResource.HINT nullAnimationFactory)
    (progressCanvas.addPortion portion loadingString (if (< index 1073741823) (- (setx index (+ index 1)) 1) (if (!= index 2147483647) (- (setx index (+ index 1)) 1) (+ (setx index (- 2147483648)) 4294967295))))
    (imageCompleteUtil.waitForImage touchButtonTurnLeftResourceImage touchButtonTurnLeftResource.RESOURCE)
    (self.add touchButtonTurnLeftResource.RESOURCE (OneRowSpriteIndexedAnimationFactory.createFactory touchButtonTurnLeftResourceImage (AnimationBehaviorFactory.getInstance)))
    (self.add touchButtonTurnLeftResource.HINT nullAnimationFactory)
    (progressCanvas.addPortion portion loadingString (if (< index 1073741823) (- (setx index (+ index 1)) 1) (if (!= index 2147483647) (- (setx index (+ index 1)) 1) (+ (setx index (- 2147483648)) 4294967295))))
    (imageCompleteUtil.waitForImage touchButtonTurnRightResourceImage touchButtonTurnRightResource.RESOURCE)
    (self.add touchButtonTurnRightResource.RESOURCE (OneRowSpriteIndexedAnimationFactory.createFactory touchButtonTurnRightResourceImage (AnimationBehaviorFactory.getInstance)))
    (self.add touchButtonTurnRightResource.HINT nullAnimationFactory)
    (progressCanvas.addPortion portion loadingString (if (< index 1073741823) (- (setx index (+ index 1)) 1) (if (!= index 2147483647) (- (setx index (+ index 1)) 1) (+ (setx index (- 2147483648)) 4294967295))))
    (imageCompleteUtil.waitForImage touchButtonStrafeLeftResourceImage touchButtonStrafeLeftResource.RESOURCE)
    (self.add touchButtonStrafeLeftResource.RESOURCE (OneRowSpriteIndexedAnimationFactory.createFactory touchButtonStrafeLeftResourceImage (AnimationBehaviorFactory.getInstance)))
    (self.add touchButtonStrafeLeftResource.HINT nullAnimationFactory)
    (progressCanvas.addPortion portion loadingString (if (< index 1073741823) (- (setx index (+ index 1)) 1) (if (!= index 2147483647) (- (setx index (+ index 1)) 1) (+ (setx index (- 2147483648)) 4294967295))))
    (imageCompleteUtil.waitForImage touchButtonStrafeRightResourceImage touchButtonStrafeRightResource.RESOURCE)
    (self.add touchButtonStrafeRightResource.RESOURCE (OneRowSpriteIndexedAnimationFactory.createFactory touchButtonStrafeRightResourceImage (AnimationBehaviorFactory.getInstance)))
    (self.add touchButtonStrafeRightResource.HINT nullAnimationFactory)
    (if (java_predicate (. (OperatingSystemFactory.getInstance) (getOperatingSystemInstance)) "isOverScan")
      (do
        (setv touchButtonStartHintResource (imageCache.getWithKey (. (TouchButtonStartResource.getInstance) HINT)))
        (self.add touchButtonStartResource.HINT (OneRowSpriteIndexedAnimationFactory.createFactory touchButtonStartHintResource (AnimationBehaviorFactory.getInstance))))
      (self.add touchButtonStartResource.HINT nullAnimationFactory))
    (java_super_call (super) "init" level)
    None)
  (defn isLoadingLevel [self #^ int level]
    (import org.allbinary.game.resource.ResourceLoadingLevelFactory [ResourceLoadingLevelFactory])
    (setv resourceLoadingLevelFactory (ResourceLoadingLevelFactory.getInstance))
    (if (= level (resourceLoadingLevelFactory.LOAD_TOUCH.getLevel))
      (return True)
      (return (java_super_call (super) "isLoadingLevel" level)))
    None)
  (defn isFeature [self]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (if (not (. (Features.getInstance) (isDefault (. (OpenGLFeatureFactory.getInstance) OPENGL))))
      (return True)
      (return False))
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
; from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
; from org.allbinary.animation.image.sprite.OneRowSpriteIndexedAnimationFactory import OneRowSpriteIndexedAnimationFactory
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.resource.ResourceLoadingLevelFactory import ResourceLoadingLevelFactory
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
; from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
; from org.allbinary.image.ImageCache import ImageCache
; from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.os.OperatingSystemFactory import OperatingSystemFactory
; from org.allbinary.media.image.ImageCompleteUtil import ImageCompleteUtil

