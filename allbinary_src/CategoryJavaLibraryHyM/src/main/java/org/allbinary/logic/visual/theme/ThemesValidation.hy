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
; package org.allbinary.logic.visual.theme
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(import org.allbinary.logic.control.validate.Validation [Validation])
(defclass [java_inherited_overloads] ThemesValidation [#* (java_bases Validation DomNodeInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "themeVector" None))
    None)
  (defn _init_fields [self]
    (when (not-in "themeVector" (vars self))
      (setv self.themeVector None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__.__jconstructor1 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Node")))))
      (__class__._constructor1_1 self #* args)
      (__class__._constructor1_2 self #* args))
    None)
  (defn _constructor0 [self]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.themeVector (BasicArrayListD))
    None)
  (defn _constructor1_1 [self #^ Node node]
    (__class__._java_defaults self)
    (import org.w3c.dom.Node [Node])
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn _constructor1_2 [self #^ HashMap hashMap]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn isValid [self]
    (return True))
  (defn validationInfo [self]
    (return None))
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.logic.visual.theme.ThemesData [ThemesData])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (document.createElement (. (ThemesData.getInstance) NAME)))
    (setv size (self.themeVector.size))
    (for [i (range 0 size)]
      (setv themeDomNodeInterface (self.themeVector.get i))
      (node.appendChild (themeDomNodeInterface.toXmlNode document)))
    (return node)))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

