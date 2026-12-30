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
; package views.business.context.modules.storefront.customizer.includes.style.theme
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.control.validate.ValidationComponentInterface [ValidationComponentInterface])
(import views.business.context.modules.storefront.customizer.includes.style.theme.ThemeCustomizerView [ThemeCustomizerView])
(defclass [java_inherited_overloads] EditThemeValidationView [#* (java_bases ThemeCustomizerView ValidationComponentInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    None)
  (defn isValid [self]
    (import org.allbinary.business.category.CategoryFactoryInterface [CategoryFactoryInterface])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.business.category.store.theme.StoreThemeCategoryFactory [StoreThemeCategoryFactory])
    (import org.allbinary.business.category.store.theme.StoreThemeCategoryInterface [StoreThemeCategoryInterface])
    (import org.allbinary.business.category.store.theme.StoreThemeCategoryPathValidationView [StoreThemeCategoryPathValidationView])
    (import org.allbinary.data.tree.category.CategoryLoaderFactory [CategoryLoaderFactory])
    (import org.allbinary.data.tree.category.CategoryLoaderInterface [CategoryLoaderInterface])
    (import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.w3c.dom.Document [Document])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv isValid True)
      (setv categoryFactoryInterface (StoreThemeCategoryFactory (self.getTransformInfoInterface)))
      (setv categoryLoaderInterface (CategoryLoaderFactory.getInstance categoryFactoryInterface))
      (setv rootStoreThemeCategoryInterface (categoryFactoryInterface.getRootInstance))
      (setv storeThemeCategoryInterface (categoryLoaderInterface.getAll rootStoreThemeCategoryInterface))
      (setv self.validationInterface (StoreThemeCategoryPathValidationView storeThemeCategoryInterface))
      (setv isValid (java_predicate self.validationInterface "isValid"))
      (setv domNodeInterface self.validationInterface)
      (setv document (DomDocumentHelper.create))
      (document.appendChild (domNodeInterface.toXmlNode document))
      (setv documentString (XmlDocumentHelper.toString document))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
        (self.logUtil.putF (+ "Setting Data: " (if (is-not documentString None) documentString "null")) self self.commonStrings.CONSTRUCTOR))
      (. (self.getTransformInfoInterface) (setData documentString))
      (return isValid)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put "Failed to validate" self self.commonStrings.IS_VALID e))
        (return False)))
    None)
  (defn validationInfo [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringBuffer (StringMaker))
      (stringBuffer.append (self.validationInterface.validationInfo))
      (return (str stringBuffer))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put "Failed to generate validation error info" self "validationInfo()" e))
        (return "Error Getting Validation Info")))
    None)
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn getTransformInfoInterface [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (return (java_super_call (super) "getTransformInfoInterface"))))

; from org.allbinary.business.category.CategoryFactoryInterface import CategoryFactoryInterface
; from org.allbinary.business.category.CategoryInterface import CategoryInterface
; from org.allbinary.business.category.store.theme.StoreThemeCategoryFactory import StoreThemeCategoryFactory
; from org.allbinary.business.category.store.theme.StoreThemeCategoryInterface import StoreThemeCategoryInterface
; from org.allbinary.business.category.store.theme.StoreThemeCategoryPathValidationView import StoreThemeCategoryPathValidationView
; from org.allbinary.data.tree.category.CategoryLoaderFactory import CategoryLoaderFactory
; from org.allbinary.data.tree.category.CategoryLoaderInterface import CategoryLoaderInterface
; from org.allbinary.data.tree.dom.DomNodeInterface import DomNodeInterface
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

