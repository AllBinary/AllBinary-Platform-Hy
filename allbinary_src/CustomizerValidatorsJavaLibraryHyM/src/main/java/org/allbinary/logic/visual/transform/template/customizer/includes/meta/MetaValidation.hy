;
; AllBinary Open License Version 1
; Copyright (c) 2011 AllBinary
; 
; By agreeing to this license you and any business entity you represent are
; legally bound to the AllBinary Open License Version 1 legal agreement.
; 
; You may obtain the AllBinary Open License Version 1 legal agreement from
; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
; III
; Created By: Travis Berthelot
;  
; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template.customizer.includes.meta
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_equals])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(import org.allbinary.logic.control.validate.Validation [Validation])
(defclass [java_inherited_overloads] MetaValidation [#* (java_bases Validation DomNodeInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "label" None))
    (. (vars self) (setdefault "name" None))
    (. (vars self) (setdefault "httpEquiv" None))
    (. (vars self) (setdefault "content" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "label" (vars self))
      (setv self.label None))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "httpEquiv" (vars self))
      (setv self.httpEquiv None))
    (when (not-in "content" (vars self))
      (setv self.content None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 4)
        (__class__._constructor4 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor4 [self #^ HtmlMetaAttributeData htmlMetaAttributeData #^ str label #^ str attributeValue #^ str contentValue]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeData [HtmlMetaAttributeData])
    (import org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeDataFactory [HtmlMetaAttributeDataFactory])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.label label)
    (cond
      (java_equals htmlMetaAttributeData (. (HtmlMetaAttributeDataFactory.getInstance) HTTP_EQUIV))
        (setv self.httpEquiv attributeValue)
      (java_equals htmlMetaAttributeData (. (HtmlMetaAttributeDataFactory.getInstance) NAME))
        (setv self.name attributeValue))
    (setv self.content contentValue)
    None)
  (defn _constructor1 [self #^ Document document]
    (__class__._java_defaults self)
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.w3c.dom.Document [Document])
    (. (super) (__init__))
    (__class__._init_fields self)
    (raise (Exception (. (CommonStrings.getInstance) NOT_IMPLEMENTED))))
  (defn isValid [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv valid True)
      (return valid)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put "Failed to validate form" self self.commonStrings.IS_VALID e))
        (return False)))
    None)
  (defn validationInfo [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringBuffer (StringMaker))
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
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeDataFactory [HtmlMetaAttributeDataFactory])
    (import org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaData [HtmlMetaData])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (setv htmlMetaAttributeDataFactory (HtmlMetaAttributeDataFactory.getInstance))
    (hashMap.put (. (HtmlMetaData.getInstance) LABEL) self.label)
    (hashMap.put (str htmlMetaAttributeDataFactory.NAME) self.name)
    (hashMap.put (str htmlMetaAttributeDataFactory.HTTP_EQUIV) self.httpEquiv)
    (hashMap.put (str htmlMetaAttributeDataFactory.CONTENT) self.content)
    (return hashMap))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaData [HtmlMetaData])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node ((getattr ModDomHelper "createNameValueNodes_j3_2" ModDomHelper.createNameValueNodes) document (. (HtmlMetaData.getInstance) NAME) (self.toHashMap)))
    (return node)))

; from java.util.HashMap import HashMap
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeData import HtmlMetaAttributeData
; from org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeDataFactory import HtmlMetaAttributeDataFactory
; from org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaData import HtmlMetaData
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

