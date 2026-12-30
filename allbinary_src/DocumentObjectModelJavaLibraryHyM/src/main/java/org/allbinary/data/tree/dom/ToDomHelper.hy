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
; package org.allbinary.data.tree.dom
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass ToDomHelper []
  (defn __init__ [self]
    None)
  (defn [staticmethod] convertNull [#^ str value]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (when (is value None)
      (setv value (. (StringUtil.getInstance) NULL_STRING)))
    (return value)))

; from org.allbinary.logic.string.StringUtil import StringUtil

