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
; package org.allbinary.logic.io
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass InputOutputTypeData []
  (setv #^ InputOutputTypeData instance None)
  (defn _init_fields [self]
    (setv self.NAME "INPUT_OUTPUT_TYPE_NAME")
    (setv self.FILE "INPUT_OUTPUT_TYPE_FILE")
    (setv self.RESPONSE "INPUT_OUTPUT_TYPE_RESPONSE")
    (setv self.DB "INPUT_OUTPUT_TYPE_DB")
    (setv self.JSP "jsp")
    (setv self.JSP_FRAGMENT "jspf")
    (setv self.PHP "php")
    (setv self.ASP "asp")
    (setv self.PL "pl")
    (setv self.DEFAULT self.JSP)
    (setv self.DEFAULT_FRAGMENT self.JSP_FRAGMENT)
    None)
  (defn [staticmethod] getInstance []
    (return InputOutputTypeData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _InputOutputTypeData_instance []
  (return (InputOutputTypeData)))

(lazy_static InputOutputTypeData "instance" _InputOutputTypeData_instance)

