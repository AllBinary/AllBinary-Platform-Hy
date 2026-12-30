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
; package org.allbinary.logic.visual.transform.template.customizer.widgets.title
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass TitleView [DomNodeInterface]
  (setv #^ str NAME "None")
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "title" (vars self))
      (setv self.title None))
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
    (__class__._init_fields self)
    (setv self.title TitleView.NAME)
    None)
  (defn _constructor1_1 [self #^ Node node]
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData [TitleData])
    (import org.allbinary.data.tree.dom.DomData [DomData])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (setv titleTextNode (DomSearchHelper.getNode (. (TitleData.getInstance) TEXT) (node.getChildNodes)))
    (setv valueNode (DomSearchHelper.getNode DomData.VALUE (titleTextNode.getChildNodes)))
    (setv self.title (DomNodeHelper.getTextNodeValue valueNode))
    (when (. (StringValidationUtil.getInstance) (isEmpty self.title))
      (setv self.title TitleView.NAME))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Title: " (if (is-not (setx _js (self.getTitle)) None) _js "null")) self "Consructor()"))
    None)
  (defn _constructor1_2 [self #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "HashMap: " (if (is-not (setx _js (str hashMap)) None) _js "null")) self self.commonStrings.CONSTRUCTOR))
    (self.getFormData hashMap)
    None)
  (defn getTitle [self]
    (return self.title))
  (defn getFormData [self #^ HashMap hashMap]
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData [TitleData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv self.title (hashMap.get (. (TitleData.getInstance) TEXT)))
    (when (. (StringValidationUtil.getInstance) (isEmpty self.title))
      (setv self.title TitleView.NAME))
    None)
  (defn toHashMap [self]
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData [TitleData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put (. (TitleData.getInstance) TEXT) (self.getTitle))
    (return hashMap))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData [TitleData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv hashMap (self.toHashMap))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "TitleView HashMap: " (if (is-not (setx _js (str hashMap)) None) _js "null")) self "toXmlNode()"))
    (return ((getattr ModDomHelper "createNameValueNodes_j3_2" ModDomHelper.createNameValueNodes) document (. (TitleData.getInstance) NAME) hashMap))))

; from java.util.HashMap import HashMap
; from org.allbinary.data.tree.dom.DomData import DomData
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

