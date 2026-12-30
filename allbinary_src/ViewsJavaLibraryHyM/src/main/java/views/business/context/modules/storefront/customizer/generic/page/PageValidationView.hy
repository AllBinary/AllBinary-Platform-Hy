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
; package views.business.context.modules.storefront.customizer.generic.page
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.control.validate.ValidationComponentInterface [ValidationComponentInterface])
(import views.business.context.modules.storefront.customizer.generic.page.PageView [PageView])
(defclass [java_inherited_overloads] PageValidationView [#* (java_bases PageView ValidationComponentInterface)]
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
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "View Name: " (if (is-not (setx _js (transformInfoInterface.getName)) None) _js "null")) self "PageViewValidation()"))
    None)
  (defn isValid [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.data.tables.transform.info.TransformInfoEntity [TransformInfoEntity])
    (import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder [TransformInfoEntityBuilder])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.visual.transform.info.TransformInfo [TransformInfo])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface [TransformInfoHttpInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface [TransformInfoObjectConfigInterface])
    (import org.allbinary.logic.visual.transform.template.customizer.page.PageValidation [PageValidation])
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData [TitleData])
    (import org.w3c.dom.Document [Document])
    (import views.business.context.modules.storefront.customizer.CustomizerUtil [CustomizerUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv isValid True)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF self.commonStrings.START self self.commonStrings.IS_VALID))
      (setv transformInfoEntityInterface (TransformInfoEntityBuilder.getInstance))
      (setv pageObjectConfigInterface (. (self.getTransformInfoInterface) (getObjectConfigInterface)))
      (setv allViewsToBeModifiedVector (pageObjectConfigInterface.getGroupTransforms))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "Views To Be Modified: " (str (allViewsToBeModifiedVector.size))) self "get(transformInfoInterface)"))
      (setv size (allViewsToBeModifiedVector.size))
      (for [index (range 0 size)]
        (setv transformInfoInterface (allViewsToBeModifiedVector.get index))
        (setv viewNameOfViewToBeModified (transformInfoInterface.getName))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (setv stringBuffer (StringMaker))
          (stringBuffer.append (. (self.getTransformInfoInterface) (getName)))
          (stringBuffer.append " is modifying view: ")
          (stringBuffer.append viewNameOfViewToBeModified)
          (self.logUtil.putF (str stringBuffer) self "insert()"))
        (setv httpTransformInfoInterface (self.getTransformInfoInterface))
        (setv specifiedTransformInfoInterface (transformInfoEntityInterface.get viewNameOfViewToBeModified (httpTransformInfoInterface.getPropertiesHashMap) (httpTransformInfoInterface.getPageContext)))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (setv stringBuffer (StringMaker))
          (stringBuffer.append (. (self.getTransformInfoInterface) (getName)))
          (stringBuffer.append " is adding data to view: ")
          (stringBuffer.append viewNameOfViewToBeModified)
          (self.logUtil.putF (str stringBuffer) self "insert()"))
        (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
        (setv title (java_substring (specifiedTransformInfoInterface.getName) (len (. (self.getTransformInfoInterface) (getStoreName)))))
        (if (= (java_compare_to title "index") 0)
          (hashMap.put (. (TitleData.getInstance) TEXT) (+ (if (is-not (setx _js (. (self.getTransformInfoInterface) (getStoreName))) None) _js "null") " - Home Page"))
          (hashMap.put (. (TitleData.getInstance) TEXT) (+ (if (is-not (setx _js (. (self.getTransformInfoInterface) (getStoreName))) None) _js "null") " -" (if (is-not title None) title "null"))))
        (setv pageValidation (PageValidation hashMap))
        (when (= (java_predicate pageValidation "isValid") False)
          (setv isValid False))
        (when (= isValid True)
          (setv document (DomDocumentHelper.create))
          (document.appendChild (pageValidation.toXmlNode document))
          (setv documentString (XmlDocumentHelper.toString document))
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
            (setv stringBuffer (StringMaker))
            (stringBuffer.append viewNameOfViewToBeModified)
            (stringBuffer.append " is changing data in ")
            (stringBuffer.append (str (specifiedTransformInfoInterface.getDataFilePath)))
            (stringBuffer.append " to the following data:\n")
            (stringBuffer.append documentString)
            (self.logUtil.putF (str stringBuffer) self self.commonStrings.IS_VALID))
          (. (CustomizerUtil.getInstance) (write specifiedTransformInfoInterface documentString))))
      (return isValid)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put "Failed to validate" self self.commonStrings.IS_VALID e))
        (return False)))
    None)
  (defn validationInfo [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.data.tables.transform.info.TransformInfoEntity [TransformInfoEntity])
    (import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder [TransformInfoEntityBuilder])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.visual.transform.info.TransformInfo [TransformInfo])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface [TransformInfoHttpInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface [TransformInfoObjectConfigInterface])
    (import org.allbinary.logic.visual.transform.template.customizer.page.PageValidation [PageValidation])
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData [TitleData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv stringBuffer (StringMaker))
      (setv transformInfoEntityInterface (TransformInfoEntityBuilder.getInstance))
      (setv objectConfig (. (self.getTransformInfoInterface) (getObjectConfigInterface)))
      (setv httpTransformInfoInterface (self.getTransformInfoInterface))
      (setv allViewsToBeModifiedVector (objectConfig.getGroupTransforms))
      (setv size (allViewsToBeModifiedVector.size))
      (for [index (range 0 size)]
        (setv transformInfoInterface (allViewsToBeModifiedVector.get index))
        (setv viewNameOfViewToBeModified (transformInfoInterface.getName))
        (setv specifiedTransformInfoInterface (transformInfoEntityInterface.get viewNameOfViewToBeModified (httpTransformInfoInterface.getPropertiesHashMap) (httpTransformInfoInterface.getPageContext)))
        (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
        (setv title (java_substring (specifiedTransformInfoInterface.getName) (len (. (self.getTransformInfoInterface) (getStoreName)))))
        (if (= (java_compare_to title "index") 0)
          (hashMap.put (. (TitleData.getInstance) TEXT) (+ (if (is-not (setx _js (. (self.getTransformInfoInterface) (getStoreName))) None) _js "null") " - Home Page"))
          (hashMap.put (. (TitleData.getInstance) TEXT) (+ (if (is-not (setx _js (. (self.getTransformInfoInterface) (getStoreName))) None) _js "null") " -" (if (is-not title None) title "null"))))
        (setv pageValidation (PageValidation hashMap))
        (when (= (java_predicate pageValidation "isValid") False)
          (stringBuffer.append (+ "TransformInfo Name for PageValidation:" (if (is-not (setx _js (specifiedTransformInfoInterface.getName)) None) _js "null")))
          (stringBuffer.append (+ "PageValidation:" (java_str hashMap)))
          (stringBuffer.append (+ "PageValidation Info:" (if (is-not (setx _js (pageValidation.validationInfo)) None) _js "null")))))
      (return (str stringBuffer))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put "Failed to generate validation error info" self "validationInfo()" e))
        (return "An auto generated page name was invalid.")))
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

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.data.tables.transform.info.TransformInfoEntity import TransformInfoEntity
; from org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder import TransformInfoEntityBuilder
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.visual.transform.info.TransformInfo import TransformInfo
; from org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface import TransformInfoHttpInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface import TransformInfoObjectConfigInterface
; from org.allbinary.logic.visual.transform.template.customizer.page.PageValidation import PageValidation
; from org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData import TitleData
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from views.business.context.modules.storefront.customizer.CustomizerUtil import CustomizerUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

