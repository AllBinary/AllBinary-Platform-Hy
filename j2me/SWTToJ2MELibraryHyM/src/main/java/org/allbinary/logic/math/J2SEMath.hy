; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.logic.math
(import __future__ [annotations])
(import math)
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass J2SEMath []
  (setv #^ J2SEMath instance None)
  (defn [staticmethod] getInstance []
    (return J2SEMath.instance))
  (defn round [self #^ float value]
    (return (java_round value 32)))
  (defn abs [self #^ float value]
    (return (if (< value 0.0) (- value) value)))
  (defn absdouble [self #^ float value]
    (return (if (< value 0.0) (- value) value))))

(defn _J2SEMath_instance []
  (return (J2SEMath)))

(lazy_static J2SEMath "instance" _J2SEMath_instance)

