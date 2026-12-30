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
; package org.allbinary.animation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
(import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface [ProceduralAnimationInterfaceFactoryInterface])
(defclass NullIndexedAnimationFactory [#* (java_bases AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface)]
  (setv #^ (get list IndexedAnimation) NULL_INDEXED_ANIMATION_ARRAY (* [None] 0))
  (setv #^ NullIndexedAnimationFactory NULL_INDEXED_ANIMATION_FACTORY None)
  (defn _init_fields [self]
    (setv self.NULL_ANIMATION (NullIndexedAnimationInner))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getFactoryInstance []
    (return NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_FACTORY))
  (defn getInstance [self #^ int instanceId]
    (return self.NULL_ANIMATION))
  (defn getInstanceAnimation [self #^ Animation animationInterface]
    (return self.NULL_ANIMATION))
  (defn setInitialScale [self #^ ScaleProperties scaleProperties]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    None))

; from org.allbinary.media.ScaleProperties import ScaleProperties
(import org.allbinary.animation.NullIndexedAnimationInner [NullIndexedAnimationInner])
(defn _NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_FACTORY []
  (return (NullIndexedAnimationFactory)))

(lazy_static NullIndexedAnimationFactory "NULL_INDEXED_ANIMATION_FACTORY" _NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_FACTORY)

