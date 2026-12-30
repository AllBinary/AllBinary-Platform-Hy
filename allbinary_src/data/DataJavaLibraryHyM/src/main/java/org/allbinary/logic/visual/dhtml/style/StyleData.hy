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
; package org.allbinary.logic.visual.dhtml.style
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass StyleData []
  (setv #^ StyleData instance None)
  (defn _init_fields [self]
    (setv self.NAME "STYLE_NAME")
    (setv self.NAMEMAXLEN 255)
    None)
  (defn [staticmethod] getInstance []
    (return StyleData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _StyleData_instance []
  (return (StyleData)))

(lazy_static StyleData "instance" _StyleData_instance)

