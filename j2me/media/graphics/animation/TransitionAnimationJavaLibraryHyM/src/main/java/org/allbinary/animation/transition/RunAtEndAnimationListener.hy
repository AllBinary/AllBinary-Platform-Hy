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
; package org.allbinary.animation.transition
(import __future__ [annotations])
(import org.allbinary.animation.transition.AnimationListenerInterface [AnimationListenerInterface])
(defclass RunAtEndAnimationListener [AnimationListenerInterface]
  (defn _init_fields [self]
    (when (not-in "runnable" (vars self))
      (setv self.runnable None))
    None)
  (defn __init__ [self runnable]
    (__class__._init_fields self)
    (setv self.runnable runnable)
    None)
  (defn onPlatformAnimationStart [self]
    None)
  (defn onPlatformAnimationEnd [self]
    None)
  (defn onPlatformAnimationRepeat [self]
    None))


