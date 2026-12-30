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
; package org.allbinary.logic.visual.dhtml.style.css.property
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CssPropertyData []
  (setv #^ CssPropertyData instance None)
  (defn _init_fields [self]
    (setv self.NAME "CSS_PROPERTY_NAME")
    (setv self.VALUES "CSS_PROPERTY_VALUES")
    None)
  (defn [staticmethod] getInstance []
    (return CssPropertyData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _CssPropertyData_instance []
  (return (CssPropertyData)))

(lazy_static CssPropertyData "instance" _CssPropertyData_instance)

