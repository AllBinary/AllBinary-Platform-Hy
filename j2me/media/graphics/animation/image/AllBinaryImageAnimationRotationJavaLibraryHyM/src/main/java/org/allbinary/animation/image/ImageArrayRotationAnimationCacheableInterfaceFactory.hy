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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.util.cache.CacheableInterfaceFactoryInterface [CacheableInterfaceFactoryInterface])
(defclass ImageArrayRotationAnimationCacheableInterfaceFactory [CacheableInterfaceFactoryInterface]
  (defn getInstance [self #^ object key]
    (import org.allbinary.animation.image.ImageArrayRotationAnimationCacheable [ImageArrayRotationAnimationCacheable])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.logic.util.cache.CacheableInterface [CacheableInterface])
    (return (ImageArrayRotationAnimationCacheable key (AnimationBehavior.getInstance)))))

; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.logic.util.cache.CacheableInterface import CacheableInterface

