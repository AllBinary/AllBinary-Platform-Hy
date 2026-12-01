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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.logic.math.vector.MathVector [MathVector])
(defclass [java_inherited_overloads] YAxisMathVector [MathVector]
  (defn __init__ [self magnitudeBasicDecimal direction]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (. (super) (__init__ magnitudeBasicDecimal direction))
    (self.calculate)
    None)
  (defn getResult [self]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (return self.resultBasicDecimal))
  (defn calculate [self]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (setv result (YAxisMathVectorUtil.calculate (. (self.getMagnitude) (getUnscaled)) (self.getDirection)))
    (setv self.resultBasicDecimal (BasicDecimal result))
    None))

; from org.allbinary.logic.math.BasicDecimal import BasicDecimal

