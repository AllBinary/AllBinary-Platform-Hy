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
(defclass NullAnimationFactory [#* (java_bases AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface)]
  (setv #^ NullAnimationFactory NULL_NOT_FOR_USE_ANIMATION_FACTORY None)
  (setv #^ NullAnimationFactory NULL_ANIMATION_FACTORY None)
  (defn _init_fields [self]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (setv _java_listener_owner self)
    (defclass _JavaListenerN65758 [Animation]
      (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
        (import javax.microedition.lcdui.Graphics [Graphics])
        None))
    (setv self.NULL_ANIMATION (_JavaListenerN65758))
    (setv self.EMPTY_ARRAY (* [None] 0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getFactoryInstance []
    (return NullAnimationFactory.NULL_ANIMATION_FACTORY))
  (defn getInstance [self #^ int instanceId]
    (return self.NULL_ANIMATION))
  (defn getInstanceAnimation [self #^ Animation animationInterface]
    (return self.NULL_ANIMATION))
  (defn setInitialScale [self #^ ScaleProperties scaleProperties]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.media.ScaleProperties import ScaleProperties
(import org.allbinary.animation.Animation [Animation])
(defn _NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORY []
  (return (NullAnimationFactory)))

(lazy_static NullAnimationFactory "NULL_NOT_FOR_USE_ANIMATION_FACTORY" _NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORY)
(defn _NullAnimationFactory_NULL_ANIMATION_FACTORY []
  (return (NullAnimationFactory)))

(lazy_static NullAnimationFactory "NULL_ANIMATION_FACTORY" _NullAnimationFactory_NULL_ANIMATION_FACTORY)

