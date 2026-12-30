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
; package org.allbinary.graphics.displayable.screen
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass DisplayPointScalar []
  (setv #^ DisplayPointScalar instance None)
  (defn [staticmethod] getInstance []
    (return DisplayPointScalar.instance))
  (defn __init__ [self]
    None)
  (defn processX [self #^ int value]
    (return value))
  (defn processY [self #^ int value]
    (return value))
  (defn process [self #^ GPoint point]
    (import org.allbinary.graphics.GPoint [GPoint])
    (return point)))

; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
(defn _DisplayPointScalar_instance []
  (return (DisplayPointScalar)))

(lazy_static DisplayPointScalar "instance" _DisplayPointScalar_instance)

