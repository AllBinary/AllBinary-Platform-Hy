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
; package org.allbinary.logic.visual.dhtml.html.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.visual.dhtml.html.input.HtmlValueInput [HtmlValueInput])
(defclass [java_inherited_overloads] HtmlRadioInput [HtmlValueInput]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "CHECKED" None))
    None)
  (defn _init_fields [self]
    (setv self.CHECKED "checked")
    None)
  (defn __init__ [self #^ str before #^ str name #^ str value #^ str after]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.dhtml.html.input.HtmlInputData [HtmlInputData])
    (. (super) (__init__ before (. (HtmlInputData.getInstance) RADIO) name value after))
    (__class__._init_fields self)
    None)
  (defn setSelected [self]
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (java_super_call (super) "addAttribute" self.CHECKED (. (BooleanFactory.getInstance) TRUE_STRING))
    None))

; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory

