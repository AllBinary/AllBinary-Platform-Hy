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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.visual.dhtml.html.HtmlTag [HtmlTag])
(defclass [java_inherited_overloads] HtmlCell [HtmlTag]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "END" None))
    (. (vars self) (setdefault "START" None))
    (. (vars self) (setdefault "ENDTAG" None))
    (. (vars self) (setdefault "HEIGHT" None))
    (. (vars self) (setdefault "WIDTH" None))
    (. (vars self) (setdefault "height" None))
    (. (vars self) (setdefault "width" None))
    (. (vars self) (setdefault "before" None))
    (. (vars self) (setdefault "body" None))
    (. (vars self) (setdefault "after" None))
    None)
  (defn _init_fields [self]
    (setv self.END ">")
    (setv self.START "<td ")
    (setv self.ENDTAG "</td>")
    (setv self.HEIGHT "height")
    (setv self.WIDTH "width")
    (when (not-in "height" (vars self))
      (setv self.height None))
    (when (not-in "width" (vars self))
      (setv self.width None))
    (when (not-in "before" (vars self))
      (setv self.before None))
    (when (not-in "body" (vars self))
      (setv self.body None))
    (when (not-in "after" (vars self))
      (setv self.after None))
    None)
  (defn __init__ [self #^ str before #^ str width #^ str height #^ str after]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.before (java_new_string before))
    (setv self.after (java_new_string after))
    (setv self.height (java_new_string height))
    (setv self.width (java_new_string width))
    (self.addAttribute self.HEIGHT self.height)
    (self.addAttribute self.WIDTH self.width)
    None)
  (defn addText [self #^ str body]
    (setv self.body body)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv stringUtil (StringUtil.getInstance))
    (setv result stringUtil.EMPTY_STRING)
    (setv attributeKeys (. (self.otherAttributes.keySet) (toArray)))
    (setv attributeSize (len attributeKeys))
    (setv result self.before)
    (setv result (if (is-not result None) result "null"))
    (+= result (java_str self.START))
    (setv result (if (is-not result None) result "null"))
    (+= result " ")
    (for [i (range 0 attributeSize)]
      (setv key (get attributeKeys i))
      (setv value (self.otherAttributes.get key))
      (when (and (is-not value None) (!= (java_compare_to value stringUtil.EMPTY_STRING) 0))
        (setv result (if (is-not result None) result "null"))
        (+= result (java_str key))
        (setv result (if (is-not result None) result "null"))
        (+= result "=\"")
        (setv result (if (is-not result None) result "null"))
        (+= result (java_str value))
        (setv result (if (is-not result None) result "null"))
        (+= result "\" ")))
    (setv result (if (is-not result None) result "null"))
    (+= result (java_str self.END))
    (setv result (if (is-not result None) result "null"))
    (+= result (java_str self.body))
    (setv result (if (is-not result None) result "null"))
    (+= result (java_str self.ENDTAG))
    (setv result (if (is-not result None) result "null"))
    (+= result (java_str self.after))
    (return result))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringUtil import StringUtil

