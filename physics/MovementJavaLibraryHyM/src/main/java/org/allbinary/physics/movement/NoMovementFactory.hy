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
; package org.allbinary.physics.movement
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass NoMovementFactory []
  (setv #^ NoMovementFactory instance None)
  (defn _init_fields [self]
    (setv self.movement (Movement))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return NoMovementFactory.instance))
  (defn getMovmentInstance [self]
    (return self.movement)))

(import org.allbinary.physics.movement.Movement [Movement])
(defn _NoMovementFactory_instance []
  (return (NoMovementFactory)))

(lazy_static NoMovementFactory "instance" _NoMovementFactory_instance)

