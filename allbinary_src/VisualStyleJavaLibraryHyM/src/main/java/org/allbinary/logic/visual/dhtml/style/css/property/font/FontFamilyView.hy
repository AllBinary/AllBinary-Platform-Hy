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
; package org.allbinary.logic.visual.dhtml.style.css.property.font
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyView [CssPropertyView])
(defclass [java_inherited_overloads] FontFamilyView [CssPropertyView]
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor0 [self]
    (import org.allbinary.logic.visual.dhtml.style.css.property.font.FontFamilyData [FontFamilyData])
    (import org.allbinary.logic.visual.dhtml.style.css.property.CssProperty [CssProperty])
    (. (super) (__init__ (CssProperty (. (FontFamilyData.getInstance) VALUE))))
    None)
  (defn _constructor1 [self #^ Node node]
    (import org.allbinary.logic.visual.dhtml.style.css.property.CssProperty [CssProperty])
    (import org.w3c.dom.Node [Node])
    (. (super) (__init__ (CssProperty node)))
    None))

; from org.allbinary.logic.visual.dhtml.style.css.property.CssProperty import CssProperty
; from org.w3c.dom.Node import Node

