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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass CssProperty [DomNodeInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "propertyName" (vars self))
      (setv self.propertyName None))
    (when (not-in "cssPropertyValues" (vars self))
      (setv self.cssPropertyValues None))
    None)
  (defn __init__ [self #* args]
    (when (= (len args) 1)
      (__class__.__jconstructor1 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (if (and True (or (is (get args 0) None) (isinstance (get args 0) str)))
      (__class__._constructor1_1 self #* args)
      (__class__._constructor1_2 self #* args))
    None)
  (defn _constructor1_1 [self #^ str name]
    (import org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValues [CssPropertyValues])
    (__class__._init_fields self)
    (setv self.propertyName name)
    (setv self.cssPropertyValues (CssPropertyValues))
    None)
  (defn _constructor1_2 [self #^ Node node]
    (import org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyData [CssPropertyData])
    (import org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValues [CssPropertyValues])
    (import org.allbinary.data.tree.dom.DomData [DomData])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (setv propertyNode (DomSearchHelper.getNode DomData.VALUE (node.getChildNodes)))
    (setv self.propertyName (DomNodeHelper.getTextNodeValue propertyNode))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) STYLE))
      (self.logUtil.putF (+ "Name: " (if (is-not (setx _js (self.getName)) None) _js "null")) self "CssProperty()"))
    (setv propertyValuesNode (DomSearchHelper.getNode (. (CssPropertyData.getInstance) VALUES) (node.getChildNodes)))
    (setv self.cssPropertyValues (CssPropertyValues propertyValuesNode))
    None)
  (defn getName [self]
    (return self.propertyName))
  (defn toHashMap [self]
    (import org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyData [CssPropertyData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put (. (CssPropertyData.getInstance) NAME) self.propertyName)
    (return hashMap))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyData [CssPropertyData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv hashMap (self.toHashMap))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "CssView HashMap: " (if (is-not (setx _js (str hashMap)) None) _js "null")) self "toXmlNode()"))
    (setv node ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document (. (CssPropertyData.getInstance) NAME) self.propertyName))
    (node.appendChild (self.cssPropertyValues.toXmlNode document))
    (return node)))

; from java.util.HashMap import HashMap
; from org.allbinary.data.tree.dom.DomData import DomData
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

