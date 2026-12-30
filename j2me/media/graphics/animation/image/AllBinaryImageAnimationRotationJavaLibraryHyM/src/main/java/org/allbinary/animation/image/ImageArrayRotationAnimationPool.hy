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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.util.cache.BasicArrayListResetablePool [BasicArrayListResetablePool])
(defclass [java_inherited_overloads] ImageArrayRotationAnimationPool [BasicArrayListResetablePool]
  (setv #^ PoolInterface IMAGE_ROTATION_ANIMATION_POOL None)
  (defn __init__ [self #^ CacheableInterfaceFactoryInterface cacheableInterfaceFactoryInterface]
    (import org.allbinary.logic.util.cache.CacheableInterfaceFactoryInterface [CacheableInterfaceFactoryInterface])
    (. (super) (__init__ cacheableInterfaceFactoryInterface))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.util.cache.PoolInterface [PoolInterface])
    (return ImageArrayRotationAnimationPool.IMAGE_ROTATION_ANIMATION_POOL))
  (defn remove [self #^ object key]
    (import org.allbinary.logic.util.cache.CacheableInterface [CacheableInterface])
    (setv cacheableInterface (java_super_call (super) "remove" key))
    (setv allBinaryImageRotationAnimationInfo key)
    (setv imageArrayRotationAnimationCacheable cacheableInterface)
    (imageArrayRotationAnimationCacheable.setImageArray (allBinaryImageRotationAnimationInfo.getImageArray))
    (return cacheableInterface)))

; from org.allbinary.logic.util.cache.CacheableInterface import CacheableInterface
; from org.allbinary.logic.util.cache.CacheableInterfaceFactoryInterface import CacheableInterfaceFactoryInterface
; from org.allbinary.logic.util.cache.PoolInterface import PoolInterface
(defn _ImageArrayRotationAnimationPool_IMAGE_ROTATION_ANIMATION_POOL []
  (import org.allbinary.animation.image.ImageArrayRotationAnimationCacheableInterfaceFactory [ImageArrayRotationAnimationCacheableInterfaceFactory])
  (import org.allbinary.logic.util.cache.PoolInterface [PoolInterface])
  (return (ImageArrayRotationAnimationPool (ImageArrayRotationAnimationCacheableInterfaceFactory))))

(lazy_static ImageArrayRotationAnimationPool "IMAGE_ROTATION_ANIMATION_POOL" _ImageArrayRotationAnimationPool_IMAGE_ROTATION_ANIMATION_POOL)

