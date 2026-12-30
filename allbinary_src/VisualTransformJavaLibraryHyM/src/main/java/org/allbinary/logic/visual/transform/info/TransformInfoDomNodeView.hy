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
; package org.allbinary.logic.visual.transform.info
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(import org.allbinary.logic.visual.transform.info.TransformInfoDomNode [TransformInfoDomNode])
(defclass [java_inherited_overloads] TransformInfoDomNodeView [#* (java_bases TransformInfoDomNode DomNodeInterface)]
  (defn __init__ [self #* args]
    (cond
      (= (len args) 2)
        (__class__.__jconstructor2 self #* args)
      (= (len args) 1)
        (__class__.__jconstructor1 self #* args))
    None)
  (defn __jconstructor2 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "TransformInfoInterface")))) (or (is (get args 1) None) (isinstance (get args 1) str)))
      (__class__._constructor2_1 self #* args)
      (__class__._constructor2_2 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "TransformInfoInterface")))))
      (__class__._constructor1_1 self #* args)
      (__class__._constructor1_2 self #* args))
    None)
  (defn _constructor2_1 [self #^ TransformInfoInterface transformInfoInterface #^ str mapping]
    (. (super) (__init__ transformInfoInterface mapping))
    None)
  (defn _constructor1_1 [self #^ TransformInfoInterface transformInfoInterface]
    (. (super) (__init__ transformInfoInterface))
    None)
  (defn _constructor2_2 [self #^ str name #^ str mappedName]
    (. (super) (__init__ name mappedName))
    None)
  (defn _constructor1_2 [self #^ str name]
    (. (super) (__init__ name None))
    None)
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (import org.w3c.dom.Attr [Attr])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.NamedNodeMap [NamedNodeMap])
    (import org.w3c.dom.Node [Node])
    (setv transformInfoData (TransformInfoData.getInstance))
    (setv subViewNode (document.createElement transformInfoData.NAME))
    (setv viewNameAttr (document.createAttribute transformInfoData.NAME))
    (viewNameAttr.setValue (. (self.getTransformInfoInterface) (getName)))
    (setv componentNodeAttributes (subViewNode.getAttributes))
    (componentNodeAttributes.setNamedItem viewNameAttr)
    (when (is-not (self.getMappedName) None)
      (setv mappedNameAttr (document.createAttribute transformInfoData.MAPPED))
      (mappedNameAttr.setValue (self.getMappedName))
      (componentNodeAttributes.setNamedItem mappedNameAttr))
    (return subViewNode)))

; from org.w3c.dom.Attr import Attr
; from org.w3c.dom.Document import Document
; from org.w3c.dom.NamedNodeMap import NamedNodeMap
; from org.w3c.dom.Node import Node

