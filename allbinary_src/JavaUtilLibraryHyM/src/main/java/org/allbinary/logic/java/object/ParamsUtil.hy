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
(defclass ParamsUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] viewParams [#^ (get list type) params]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (if (is-not params None)
      (do
        (setv stringBuffer (StringMaker))
        (for [index (range 0 (len params))]
          (stringBuffer.append " ")
          (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (get params index)))))
        (return (str stringBuffer)))
      (return "Params Null"))
    None))

; from org.allbinary.logic.string.StringMaker import StringMaker

