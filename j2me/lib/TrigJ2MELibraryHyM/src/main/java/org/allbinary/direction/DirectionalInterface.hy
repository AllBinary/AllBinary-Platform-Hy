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
; package org.allbinary.direction
; Java interface
(import __future__ [annotations])
(defclass DirectionalInterface []
  (defn setFrameByDirection [self direction]
    (raise (NotImplementedError)))
  (defn setFrameToAngle [self angle]
    (import org.allbinary.math.Angle [Angle])
    (raise (NotImplementedError)))
  (defn adjustFrameToAngle [self newAngle]
    (import org.allbinary.math.Angle [Angle])
    (raise (NotImplementedError)))
  (defn adjustFrame [self angle]
    (raise (NotImplementedError))))

; from org.allbinary.math.Angle import Angle

