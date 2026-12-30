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
(import org.allbinary.animation.VectorAnimationFactoryInterface [VectorAnimationFactoryInterface])
(defclass TimedVectorAnimationFactory [VectorAnimationFactoryInterface]
  (defn getInstance [self #^ (get list (get list (get list int))) points #^ BasicColor basicColor]
    (import org.allbinary.animation.TimedVectorAnimation [TimedVectorAnimation])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return (TimedVectorAnimation points basicColor (AnimationBehavior.getInstance)))))

; from org.allbinary.graphics.color.BasicColor import BasicColor

