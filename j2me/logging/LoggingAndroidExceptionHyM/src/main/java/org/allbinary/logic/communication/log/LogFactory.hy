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
; package org.allbinary.logic.communication.log
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
;ActualPlatform
(defclass LogFactory []
  (defn [staticmethod] getInstance [#^ str specialMessage #^ object anyType #^ str functionName #^ object exception]
    (import org.allbinary.logic.communication.log.Log [Log])
    (return (Log specialMessage anyType functionName exception)))
  (defn [staticmethod] getInstanceF [#^ str specialMessage #^ object anyType #^ str functionName]
    (return None))
  (defn [staticmethod] getInstanceSE [#^ str specialMessage #^ str className #^ str functionName #^ object exception]
    (return (LogFactory.getInstance specialMessage className functionName exception))))


