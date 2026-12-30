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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.visual.dhtml.html.input.HtmlInput [HtmlInput])
(defclass [java_inherited_overloads] HtmlValueInput [HtmlInput]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "value" None))
    (. (vars self) (setdefault "VALUE" None))
    None)
  (defn _init_fields [self]
    (when (not-in "value" (vars self))
      (setv self.value None))
    (setv self.VALUE "VALUE")
    None)
  (defn __init__ [self #^ str before #^ str type_ #^ str name #^ str value #^ str after]
    (__class__._java_defaults self)
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (. (super) (__init__ before type_ name after))
    (__class__._init_fields self)
    (setv stringUtil (StringUtil.getInstance))
    (setv self.value stringUtil.EMPTY_STRING)
    (self.addAttribute self.VALUE value)
    None))

; from org.allbinary.logic.string.StringUtil import StringUtil

