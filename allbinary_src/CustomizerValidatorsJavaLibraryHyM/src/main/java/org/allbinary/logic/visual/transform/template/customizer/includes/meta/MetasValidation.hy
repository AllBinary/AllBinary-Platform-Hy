;
; AllBinary Open License Version 1
; Copyright (c) 2011 AllBinary
; 
; By agreeing to this license you and any business entity you represent are
; legally bound to the AllBinary Open License Version 1 legal agreement.
; 
; You may obtain the AllBinary Open License Version 1 legal agreement from
; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
; II
; Created By: Travis Berthelot
;  
; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template.customizer.includes.meta
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(import org.allbinary.logic.control.validate.Validation [Validation])
(defclass [java_inherited_overloads] MetasValidation [#* (java_bases Validation DomNodeInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "storeFrontInterface" None))
    (. (vars self) (setdefault "metaValidationVector" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "storeFrontInterface" (vars self))
      (setv self.storeFrontInterface None))
    (when (not-in "metaValidationVector" (vars self))
      (setv self.metaValidationVector None))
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
  (defn _constructor1_1 [self #^ str storeName]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.template.customizer.includes.meta.MetaValidation [MetaValidation])
    (import org.allbinary.logic.visual.transform.template.customizer.includes.meta.MetaValidation [MetaValidation])
    (import org.allbinary.logic.visual.transform.template.customizer.includes.meta.MetaValidation [MetaValidation])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeDataFactory [HtmlMetaAttributeDataFactory])
    (import org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeValuesData [HtmlMetaAttributeValuesData])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.storeFrontInterface (StoreFrontFactory.getInstance storeName))
    (setv self.metaValidationVector (BasicArrayListD))
    (setv contentValue (+ (if (is-not (setx _js (self.storeFrontInterface.getName)) None) _js "null") " E-Commerce Site"))
    (setv keywordsMetaValidation (MetaValidation (. (HtmlMetaAttributeDataFactory.getInstance) NAME) "Keywords" (. (HtmlMetaAttributeValuesData.getInstance) KEYWORDS) contentValue))
    (setv abstractMetaValidation (MetaValidation (. (HtmlMetaAttributeDataFactory.getInstance) NAME) "Abstract" (. (HtmlMetaAttributeValuesData.getInstance) ABSTRACT) contentValue))
    (setv descriptionMetaValidation (MetaValidation (. (HtmlMetaAttributeDataFactory.getInstance) NAME) "Description" (. (HtmlMetaAttributeValuesData.getInstance) DESCRIPTION) contentValue))
    (self.metaValidationVector.add keywordsMetaValidation)
    (self.metaValidationVector.add abstractMetaValidation)
    (self.metaValidationVector.add descriptionMetaValidation)
    None)
  (defn _constructor1_2 [self #^ Document document]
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
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetasData [HtmlMetasData])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (document.createElement (. (HtmlMetasData.getInstance) NAME)))
    (setv metaArray (self.metaValidationVector.toArrayType (* [None] (self.metaValidationVector.size))))
    (setv size (len metaArray))
    (for [i (range 0 size)]
      (setv metaValidation (get metaArray i))
      (node.appendChild (metaValidation.toXmlNode document)))
    (return node)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeDataFactory import HtmlMetaAttributeDataFactory
; from org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeValuesData import HtmlMetaAttributeValuesData
; from org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetasData import HtmlMetasData
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

