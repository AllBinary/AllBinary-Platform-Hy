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
; package org.allbinary.logic.visual.transform.template.customizer.bodies
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(import org.allbinary.logic.control.validate.Validation [Validation])
(defclass [java_inherited_overloads] GenericBodyValidation [#* (java_bases Validation DomNodeInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "body" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "body" (vars self))
      (setv self.body None))
    None)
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
    (__class__._java_defaults self)
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.body (. (StringUtil.getInstance) EMPTY_STRING))
    None)
  (defn _constructor1_1 [self #^ Document document]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData [BodyData])
    (import org.allbinary.data.tree.dom.DomData [DomData])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv nodeList (document.getElementsByTagName (. (BodyData.getInstance) NAME)))
    (for [index (range 0 (nodeList.getLength))]
      (setv aBodyNode (nodeList.item index))
      (setv aBodyValueNode (DomSearchHelper.getNode DomData.VALUE (aBodyNode.getChildNodes)))
      (setv self.body (DomNodeHelper.getTextNodeValue aBodyValueNode)))
    None)
  (defn _constructor1_2 [self #^ HashMap hashMap]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.getFormData hashMap)
    None)
  (defn getFormData [self #^ HashMap hashMap]
    (import org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData [BodyData])
    (import java.util.HashMap [HashMap])
    (setv self.body (hashMap.get (. (BodyData.getInstance) NAME)))
    None)
  (defn isValid [self]
    (import org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData [BodyData])
    (import org.allbinary.logic.communication.sql.AbSqlData [AbSqlData])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv isValid True)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF self.commonStrings.START self self.commonStrings.IS_VALID))
      (when (not (. (StringValidationUtil.getInstance) (isValidNotRequired self.body (. (BodyData.getInstance) MIN) AbSqlData.MAXBLOB)))
        (setv isValid False))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "BodyValidation: " (java_str isValid)) self self.commonStrings.IS_VALID))
      (return isValid)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put "Failed to validate form" self self.commonStrings.IS_VALID e))
        (return False)))
    None)
  (defn validationInfo [self]
    (import org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData [BodyData])
    (import org.allbinary.logic.communication.sql.AbSqlData [AbSqlData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringBuffer (StringMaker))
      (when True
        (stringBuffer.append "Error: Data submitted is < ")
        (stringBuffer.appendint (. (BodyData.getInstance) MIN))
        (stringBuffer.append " or > ")
        (stringBuffer.appendint AbSqlData.MAXBLOB))
      (return (str stringBuffer))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put "Failed to generate validation error info" self "validationInfo()" e))
        (return "Error Validating Form")))
    None)
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData [BodyData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node ((getattr ModDomHelper "createNameValueNodes_j3_1" ModDomHelper.createNameValueNodes) document (. (BodyData.getInstance) NAME) self.body))
    (return node)))

; from java.util.HashMap import HashMap
; from org.allbinary.data.tree.dom.DomData import DomData
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.sql.AbSqlData import AbSqlData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

