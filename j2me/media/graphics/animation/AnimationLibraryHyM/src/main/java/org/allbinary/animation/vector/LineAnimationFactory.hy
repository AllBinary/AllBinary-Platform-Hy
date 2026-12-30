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
; package org.allbinary.animation.vector
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
(defclass LineAnimationFactory [AnimationInterfaceFactoryInterface]
  (defn _init_fields [self]
    (when (not-in "basicColor" (vars self))
      (setv self.basicColor None))
    None)
  (defn __init__ [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (__class__._init_fields self)
    (setv self.basicColor basicColor)
    None)
  (defn getInstance [self #^ int instanceId]
    (import org.allbinary.animation.vector.LineAnimation [LineAnimation])
    (import org.allbinary.animation.Animation [Animation])
    (return (LineAnimation self.basicColor)))
  (defn setInitialScale [self #^ ScaleProperties scaleProperties]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    None))

; from org.allbinary.animation.Animation import Animation
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.media.ScaleProperties import ScaleProperties

