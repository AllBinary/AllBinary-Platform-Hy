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
; package org.allbinary.logic.visual.dhtml.html.table
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass HtmlTableData []
  (setv #^ HtmlTableData instance None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.LEFT (. (CommonStrings.getInstance) LEFT))
    (setv self.RIGHT (. (CommonStrings.getInstance) RIGHT))
    (setv self.NONE "none")
    (setv self.TOP "top")
    (setv self.BOTTOM "bottom")
    (setv self.TOPBOT "topbot")
    (setv self.SIDES "sides")
    (setv self.ALL "all")
    (setv self.BORDERED "border")
    (setv self.BASIC "basic")
    (setv self.ROWS "rows")
    (setv self.FRAMES [self.NONE self.TOP self.BOTTOM self.TOPBOT self.SIDES self.ALL self.BORDERED])
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return HtmlTableData.instance)))

; from org.allbinary.string.CommonStrings import CommonStrings
(defn _HtmlTableData_instance []
  (return (HtmlTableData)))

(lazy_static HtmlTableData "instance" _HtmlTableData_instance)

