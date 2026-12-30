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
; package org.allbinary.logic.visual.dhtml.style.css
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass CssElementView [DomNodeInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.TITLE "title")
    (setv self.DESCRIPTION "description")
    (when (not-in "value" (vars self))
      (setv self.value None))
    (when (not-in "title" (vars self))
      (setv self.title None))
    (when (not-in "description" (vars self))
      (setv self.description None))
    (when (not-in "cssElementVector" (vars self))
      (setv self.cssElementVector None))
    (when (not-in "cssPropertyVector" (vars self))
      (setv self.cssPropertyVector None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor0 [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (__class__._init_fields self)
    (setv self.cssPropertyVector (BasicArrayListD))
    (setv stringUtil (StringUtil.getInstance))
    (setv self.title stringUtil.EMPTY_STRING)
    (setv self.description stringUtil.EMPTY_STRING)
    (setv self.value stringUtil.EMPTY_STRING)
    None)
  (defn _constructor1 [self #^ Node node]
    (import org.allbinary.logic.visual.dhtml.style.css.CssElementData [CssElementData])
    (import org.allbinary.logic.visual.dhtml.style.css.CssElementsValidationFactory [CssElementsValidationFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.data.tree.dom.DomData [DomData])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.visual.dhtml.style.css.property.CssPropertiesValidationFactory [CssPropertiesValidationFactory])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (try
      (setv valueNode (DomSearchHelper.getNode DomData.VALUE (node.getChildNodes)))
      (setv self.value (DomNodeHelper.getTextNodeValue valueNode))
      (setv titleValueNode (DomSearchHelper.getNodeNoThrow self.TITLE (node.getChildNodes)))
      (if (is-not titleValueNode None)
        (setv self.title (DomNodeHelper.getTextNodeValue titleValueNode))
        (do
          (setv stringUtil (StringUtil.getInstance))
          (setv self.title stringUtil.EMPTY_STRING)))
      (setv descriptionValueNode (DomSearchHelper.getNodeNoThrow self.DESCRIPTION (node.getChildNodes)))
      (if (is-not descriptionValueNode None)
        (setv self.description (DomNodeHelper.getTextNodeValue descriptionValueNode))
        (setv self.description (. (StringUtil.getInstance) EMPTY_STRING)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (str (. (StringMaker) (append "Value: ") (append self.value) (append "\nTitle: ") (append self.title) (append "\nDescription: ") (append self.description))) self self.commonStrings.CONSTRUCTOR))
      (setv cssElementStyleNodeVector (DomSearchHelper.getAllNodes (. (CssElementData.getInstance) NAME) (node.getChildNodes)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "Child Css Elements: " (str (cssElementStyleNodeVector.size))) self "CssElementView()"))
      (setv self.cssElementVector ((getattr CssElementsValidationFactory "getInstance_j1_1" CssElementsValidationFactory.getInstance) cssElementStyleNodeVector))
      (setv nodeList (node.getChildNodes))
      (setv self.cssPropertyVector ((getattr CssPropertiesValidationFactory "getInstance_j1_1" CssPropertiesValidationFactory.getInstance) nodeList))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put (str (. (StringMaker) (append "Value: ") (append self.value) (append "\nTitle: ") (append self.title) (append "\nDescription: ") (append self.description))) self self.commonStrings.CONSTRUCTOR e))
        (raise (Exception "CssElementView"))))
    None)
  (defn getValue [self]
    (return self.value))
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.DomData [DomData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put DomData.VALUE self.value)
    (hashMap.put self.TITLE self.title)
    (hashMap.put self.DESCRIPTION self.description)
    (return hashMap))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.logic.visual.dhtml.style.css.CssElementData [CssElementData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv hashMap (self.toHashMap))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "CssView HashMap: " (if (is-not (setx _js (str hashMap)) None) _js "null")) self "toXmlNode"))
    (setv node ((getattr ModDomHelper "createNodeWithValueNodes_j3_1" ModDomHelper.createNodeWithValueNodes) document (. (CssElementData.getInstance) NAME) hashMap))
    (setv size (self.cssPropertyVector.size))
    (for [index (range 0 size)]
      (setv cssPropertyDomNodeInterface (self.cssPropertyVector.get index))
      (node.appendChild (cssPropertyDomNodeInterface.toXmlNode document)))
    (setv size2 (self.cssElementVector.size))
    (for [index (range 0 size2)]
      (setv cssElementDomNodeInterface (self.cssElementVector.get index))
      (node.appendChild (cssElementDomNodeInterface.toXmlNode document)))
    (return node)))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.data.tree.dom.DomData import DomData
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.visual.dhtml.style.css.property.CssPropertiesValidationFactory import CssPropertiesValidationFactory
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

