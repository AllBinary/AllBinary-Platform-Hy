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
    (import org.allbinary.image.ImageCache [ImageCache])
    (when (java_predicate self "isInitialized")
      (return))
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

; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.resource.ResourceLoadingLevelFactory import ResourceLoadingLevelFactory
; from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
; from org.allbinary.image.ImageCache import ImageCache
; from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
; from org.allbinary.logic.StdUtil import StdUtil

