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
; package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(import org.allbinary.logic.control.validate.ValidationInterface [ValidationInterface])
(import org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.CssStyleValidation [CssStyleValidation])
(defclass [java_inherited_overloads] EditCssStyleValidation [#* (java_bases CssStyleValidation ValidationInterface DomNodeInterface)]
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__.__jconstructor1 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Document")))))
      (__class__._constructor1_1 self #* args)
      (__class__._constructor1_2 self #* args))
    None)
  (defn _constructor0 [self]
    (. (super) (__init__))
    None)
  (defn _constructor1_1 [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (. (super) (__init__ document))
    None)
  (defn _constructor1_2 [self #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (. (super) (__init__ hashMap))
    None)
  (defn isValid [self]
    (return (java_super_call (super) "isValid")))
  (defn validationInfo [self]
    (return (java_super_call (super) "validationInfo")))
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.logic.visual.dhtml.style.StyleData [StyleData])
    (import org.allbinary.logic.visual.dhtml.style.StylesData [StylesData])
    (import org.allbinary.logic.visual.dhtml.style.color.ColorsView [ColorsView])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (document.createElement (. (StylesData.getInstance) NAME)))
    (setv styleNode (document.createElement (. (StyleData.getInstance) NAME)))
    (node.appendChild styleNode)
    (styleNode.appendChild (. (ColorsView) (toXmlNode document)))
    (setv size (self.cssStyleElementVector.size))
    (for [i (range 0 size)]
      (setv styleDomNodeInterface (self.cssStyleElementVector.get i))
      (styleNode.appendChild (styleDomNodeInterface.toXmlNode document)))
    (return node)))

; from java.util.HashMap import HashMap
; from org.allbinary.logic.visual.dhtml.style.StyleData import StyleData
; from org.allbinary.logic.visual.dhtml.style.StylesData import StylesData
; from org.allbinary.logic.visual.dhtml.style.color.ColorsView import ColorsView
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

