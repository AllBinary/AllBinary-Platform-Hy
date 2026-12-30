; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
(import org.allbinary.animation.image.AllBinaryAndroidImageRotationAnimationFactory [AllBinaryAndroidImageRotationAnimationFactory])
(defclass [java_inherited_overloads] AllBinaryPlatformImageRotationAnimationFactory [AllBinaryAndroidImageRotationAnimationFactory]
  (defn __init__ [self #^ Image image #^ int width #^ int height #^ int angleIncrement #^ AnimationBehaviorFactory animationBehaviorFactory #^ bool resizeCanvasForRotation]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (. (super) (__init__ image width height angleIncrement animationBehaviorFactory resizeCanvasForRotation))
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory

