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
; package org.allbinary.logic.java.anyType
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass MethodUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] viewAll [#^ type myClass #^ str lineBreak]
    (import org.allbinary.logic.java.anyType.ParamsUtil [ParamsUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (setv method (myClass.getMethods))
    (stringBuffer.append "Methods: ")
    (stringBuffer.append lineBreak)
    (for [index (range 0 (len method))]
      (stringBuffer.append (. (get method index) (getReturnType) (getName)))
      (stringBuffer.append " ")
      (stringBuffer.append (. (get method index) (getName)))
      (stringBuffer.append "(")
      (ParamsUtil.viewParams (. (get method index) (getParameterTypes)))
      (stringBuffer.append ")")
      (stringBuffer.append lineBreak))
    (return (str stringBuffer))))

; from java.lang.reflect.Method import Method
; from org.allbinary.logic.string.StringMaker import StringMaker

