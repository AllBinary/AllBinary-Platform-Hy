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
; package org.allbinary.logic.visual.transform.template.customizer.widgets.title
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TitleData []
  (setv #^ TitleData instance None)
  (defn _init_fields [self]
    (setv self.NAME "TITLE_NAME")
    (setv self.TEXT "TITLE_TEXT")
    (setv self.VIEWNAMEKEY "Title")
    (setv self.MAXLEN 255)
    None)
  (defn [staticmethod] getInstance []
    (return TitleData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _TitleData_instance []
  (return (TitleData)))

(lazy_static TitleData "instance" _TitleData_instance)

