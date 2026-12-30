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
; package org.allbinary.logic.visual.dhtml.html
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass HtmlTag []
  (defn _init_fields [self]
    (when (not-in "otherAttributes" (vars self))
      (setv self.otherAttributes None))
    None)
  (defn __init__ [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (__class__._init_fields self)
    (setv self.otherAttributes (. (StdUtil.getInstance) (createHashMap)))
    None)
  (defn addAttribute [self #^ str key #^ str value]
    (self.otherAttributes.put key value)
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.logic.StdUtil import StdUtil

