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
; package org.allbinary.logic.visual.dhtml.html.name
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass HtmlNameMathData []
  (setv #^ HtmlNameMathData instance None)
  (defn _init_fields [self]
    (setv self.EQUALS "_EQUALS_")
    (setv self.PLUS "_PLUS_")
    (setv self.MINUS "_MINUS_")
    (setv self.DIVIDE "_DIVIDE_")
    (setv self.MULTIPLY "_MULTIPLY_")
    None)
  (defn [staticmethod] getInstance []
    (return HtmlNameMathData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _HtmlNameMathData_instance []
  (return (HtmlNameMathData)))

(lazy_static HtmlNameMathData "instance" _HtmlNameMathData_instance)

