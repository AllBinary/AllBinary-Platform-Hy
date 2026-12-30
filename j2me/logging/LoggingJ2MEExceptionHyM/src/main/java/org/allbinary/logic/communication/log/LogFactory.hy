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
(import java.lang.JavaRuntimeStatic [lazy_static])
;ActualPlatform
(defclass LogFactory []
  (setv #^ Log LOG None)
  (defn [staticmethod] getInstanceD []
    (import org.allbinary.logic.communication.log.Log [Log])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv stringUtil (StringUtil.getInstance))
    (setv nullUtil (NullUtil.getInstance))
    (return (Log stringUtil.EMPTY_STRING nullUtil.NULL_OBJECT stringUtil.EMPTY_STRING nullUtil.NULL_OBJECT)))
  (defn [staticmethod] getInstance [#^ str specialMessage #^ object anyType #^ str functionName #^ object exception]
    (import org.allbinary.logic.communication.log.Log [Log])
    (return (Log specialMessage anyType functionName exception)))
  (defn [staticmethod] getInstanceF [#^ str specialMessage #^ object anyType #^ str functionName]
    (return LogFactory.LOG)))

; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _LogFactory_LOG []
  (import org.allbinary.logic.communication.log.Log [Log])
  (import org.allbinary.logic.NullUtil [NullUtil])
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (Log (. (StringUtil.getInstance) EMPTY_STRING) (. (NullUtil.getInstance) NULL_OBJECT) (. (StringUtil.getInstance) EMPTY_STRING) (. (NullUtil.getInstance) NULL_OBJECT))))

(lazy_static LogFactory "LOG" _LogFactory_LOG)

