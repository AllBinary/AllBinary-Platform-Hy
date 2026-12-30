; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
(defclass [java_inherited_overloads] IndexedAnimationBehaviorFactory [AnimationBehaviorFactory]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "frameDelayTime" 0))
    (. (vars self) (setdefault "loopTotal" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "frameDelayTime" (vars self))
      (setv self.frameDelayTime 0))
    (when (not-in "loopTotal" (vars self))
      (setv self.loopTotal 0))
    None)
  (defn __init__ [self #^ int loopTotal #^ long frameDelayTime]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.loopTotal loopTotal)
    (setv self.frameDelayTime frameDelayTime)
    None)
  (defn getOrCreateInstance [self]
    (import org.allbinary.animation.IndexedAnimationBehavior [IndexedAnimationBehavior])
    (return (IndexedAnimationBehavior self.loopTotal self.frameDelayTime))))


