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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass HtmlForm []
  (defn _init_fields [self]
    (setv self.FORMBEGIN "<form ")
    (setv self.END ">")
    (setv self.FORMEND "</form>")
    (setv self.ACTION "ACTION=\"")
    (setv self.GET "GET\"")
    (setv self.POST "POST\"")
    (setv self.METHODS [self.GET self.POST])
    (setv self.METHOD "METHOD=\"")
    (when (not-in "method" (vars self))
      (setv self.method None))
    (when (not-in "action" (vars self))
      (setv self.action None))
    (when (not-in "inputs" (vars self))
      (setv self.inputs None))
    None)
  (defn __init__ [self #^ str action]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
    (setv self.action action)
    (setv self.inputs (BasicArrayListD))
    None)
  (defn setPost [self]
    (setv self.method self.POST)
    None)
  (defn setGet [self]
    (setv self.method self.GET)
    None)
  (defn addInput [self #^ HtmlInput htmlInput]
    (import org.allbinary.logic.visual.dhtml.html.input.HtmlInput [HtmlInput])
    (self.inputs.add htmlInput)
    None)
  (defn addTable [self #^ HtmlTable htmlTable]
    (import org.allbinary.logic.visual.dhtml.html.table.HtmlTable [HtmlTable])
    (self.inputs.add htmlTable)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv stringUtil (StringUtil.getInstance))
    (setv result stringUtil.EMPTY_STRING)
    (setv inputArray (self.inputs.toArray))
    (setv inputSize (len inputArray))
    (setv result self.FORMBEGIN)
    (setv result (if (is-not result None) result "null"))
    (+= result (java_str self.METHOD))
    (setv result (if (is-not result None) result "null"))
    (+= result (java_str self.method))
    (setv result (if (is-not result None) result "null"))
    (+= result "\" ")
    (setv result (if (is-not result None) result "null"))
    (+= result (java_str self.ACTION))
    (setv result (if (is-not result None) result "null"))
    (+= result (java_str self.action))
    (setv result (if (is-not result None) result "null"))
    (+= result "\" ")
    (setv result (if (is-not result None) result "null"))
    (+= result (java_str self.END))
    (for [i (range 0 inputSize)]
      (setv result (if (is-not result None) result "null"))
      (+= result (java_str (str (get inputArray i))))
      (setv result (if (is-not result None) result "null"))
      (+= result " "))
    (setv result (if (is-not result None) result "null"))
    (+= result (java_str self.FORMEND))
    (return result))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.visual.dhtml.html.input.HtmlInput import HtmlInput
; from org.allbinary.logic.visual.dhtml.html.table.HtmlTable import HtmlTable

