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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ShakeEventFactory []
  (setv #^ ShakeEventFactory instance None)
  (defn _init_fields [self]
    (setv self.MICRO (ShakeEvent))
    (setv self.SMALL (ShakeEvent))
    (setv self.MEDIUM (ShakeEvent))
    (setv self.LARGE (ShakeEvent))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ShakeEventFactory.instance))
  (defn init [self]
    None))

(import org.allbinary.animation.transition.shake.ShakeEvent [ShakeEvent])
(defn _ShakeEventFactory_instance []
  (return (ShakeEventFactory)))

(lazy_static ShakeEventFactory "instance" _ShakeEventFactory_instance)

