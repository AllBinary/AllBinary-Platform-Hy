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
; package org.allbinary.logic.math.vector
(import __future__ [annotations])
(import org.allbinary.logic.math.vector.MathVectorInterface [MathVectorInterface])
(defclass MathVector [MathVectorInterface]
  (defn _init_fields [self]
    (when (not-in "magnitudeBasicDecimal" (vars self))
      (setv self.magnitudeBasicDecimal None))
    (when (not-in "direction" (vars self))
      (setv self.direction 0))
    (when (not-in "resultBasicDecimal" (vars self))
      (setv self.resultBasicDecimal None))
    None)
  (defn __init__ [self magnitudeBasicDecimal direction]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (__class__._init_fields self)
    (setv self.magnitudeBasicDecimal magnitudeBasicDecimal)
    (setv self.direction direction)
    None)
  (defn getMagnitude [self]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (return self.magnitudeBasicDecimal))
  (defn getDirection [self]
    (return self.direction))
  (defn getResult [self]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (return self.resultBasicDecimal)))

; from org.allbinary.logic.math.BasicDecimal import BasicDecimal

