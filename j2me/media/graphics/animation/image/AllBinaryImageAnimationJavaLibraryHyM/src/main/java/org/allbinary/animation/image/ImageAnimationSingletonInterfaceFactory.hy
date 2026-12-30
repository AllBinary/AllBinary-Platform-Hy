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
(import org.allbinary.animation.SingletonAnimationInterfaceFactory [SingletonAnimationInterfaceFactory])
(defclass [java_inherited_overloads] ImageAnimationSingletonInterfaceFactory [SingletonAnimationInterfaceFactory]
  (defn __init__ [self #^ Animation animationInterface #^ int width #^ int height]
    (import org.allbinary.animation.image.ImageAnimation [ImageAnimation])
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.image.AnimationFrameToImageUtil [AnimationFrameToImageUtil])
    (. (super) (__init__ (ImageAnimation (. (AnimationFrameToImageUtil.getInstance) (getInstanceWH width height animationInterface)) (AnimationBehavior.getInstance))))
    None))

; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.image.AnimationFrameToImageUtil import AnimationFrameToImageUtil

