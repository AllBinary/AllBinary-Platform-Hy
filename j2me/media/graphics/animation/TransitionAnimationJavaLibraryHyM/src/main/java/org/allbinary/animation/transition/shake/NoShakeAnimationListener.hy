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
; package org.allbinary.animation.transition.shake
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.animation.transition.shake.ShakeAnimationListener [ShakeAnimationListener])
(defclass [java_inherited_overloads] NoShakeAnimationListener [ShakeAnimationListener]
  (setv #^ ShakeAnimationListener NO_SHAKE_ANIMATION_LISTENER None)
  (defn __init__ [self]
    (. (super) (__init__))
    None))

(defn _NoShakeAnimationListener_NO_SHAKE_ANIMATION_LISTENER []
  (return (NoShakeAnimationListener)))

(lazy_static NoShakeAnimationListener "NO_SHAKE_ANIMATION_LISTENER" _NoShakeAnimationListener_NO_SHAKE_ANIMATION_LISTENER)

