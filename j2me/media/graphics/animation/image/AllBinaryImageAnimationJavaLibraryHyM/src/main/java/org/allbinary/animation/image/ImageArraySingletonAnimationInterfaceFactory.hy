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
(defclass [java_inherited_overloads] ImageArraySingletonAnimationInterfaceFactory [SingletonAnimationInterfaceFactory]
  (defn __init__ [self #^ (get list Image) imageArray]
    (import org.allbinary.animation.image.ImageArrayAnimation [ImageArrayAnimation])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (. (super) (__init__ (ImageArrayAnimation imageArray (AnimationBehavior.getInstance))))
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.animation.IndexedAnimation import IndexedAnimation
; from org.allbinary.image.IndexedAnimationToImageArrayUtil import IndexedAnimationToImageArrayUtil

