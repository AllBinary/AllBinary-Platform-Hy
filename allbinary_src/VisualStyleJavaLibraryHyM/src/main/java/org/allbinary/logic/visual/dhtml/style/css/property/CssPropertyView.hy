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
; package org.allbinary.logic.visual.dhtml.style.css.property
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass CssPropertyView [DomNodeInterface]
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "cssProperty" (vars self))
      (setv self.cssProperty None))
    None)
  (defn __init__ [self #* args]
    (when (= (len args) 1)
      (__class__.__jconstructor1 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (cond
      (and True (or (is (get args 0) None) (isinstance (get args 0) str)))
        (__class__._constructor1_1 self #* args)
      (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Node")))))
        (__class__._constructor1_2 self #* args)
      True
        (__class__._constructor1_3 self #* args))
    None)
  (defn _constructor1_1 [self #^ str name]
    (import org.allbinary.logic.visual.dhtml.style.css.property.CssProperty [CssProperty])
    (__class__._init_fields self)
    (setv self.cssProperty (CssProperty name))
    None)
  (defn _constructor1_2 [self #^ Node node]
    (import org.allbinary.logic.visual.dhtml.style.css.property.CssProperty [CssProperty])
    (import org.w3c.dom.Node [Node])
    (__class__._init_fields self)
    (setv self.cssProperty (CssProperty node))
    None)
  (defn _constructor1_3 [self #^ CssProperty cssProperty]
    (__class__._init_fields self)
    (setv self.cssProperty cssProperty)
    None)
  (defn getProperty [self]
    (return self.cssProperty))
  (defn toXmlNode [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return (self.cssProperty.toXmlNode document))))

; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

