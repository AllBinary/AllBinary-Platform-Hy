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
; package org.allbinary.logic.math.permutations
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass ComparableObject [object]
  (defn compareTo [self #^ object anyType]
    (import org.allbinary.TsUtil [TsUtil])
    (cond
      (< (. (TsUtil.getInstance) (hashCode self)) (. (TsUtil.getInstance) (hashCode anyType)))
        (return (- 1))
      (> (. (TsUtil.getInstance) (hashCode self)) (. (TsUtil.getInstance) (hashCode anyType)))
        (return 1))
    (return 0)))

; from org.allbinary.TsUtil import TsUtil

