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
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AxisMathVectorUtil []
  (setv #^ AxisMathVectorUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.math.NoDecimalTrigTable [NoDecimalTrigTable])
    (setv self.noDecimalTrigTable (NoDecimalTrigTable.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return AxisMathVectorUtil.instance))
  (defn calculateX [self magnitude angle]
    (return (java_divide (* magnitude (self.noDecimalTrigTable.cos angle)) 10)))
  (defn calculateY [self magnitude angle]
    (return (java_divide (* magnitude (self.noDecimalTrigTable.sin angle)) 10)))
  (defn calculateZ [self magnitude otherAngle]
    (return (java_divide (* magnitude (self.noDecimalTrigTable.sin otherAngle)) 10))))

; from org.allbinary.math.NoDecimalTrigTable import NoDecimalTrigTable
(defn _AxisMathVectorUtil_instance []
  (return (AxisMathVectorUtil)))

(lazy_static AxisMathVectorUtil "instance" _AxisMathVectorUtil_instance)

