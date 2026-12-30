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
; package views.business.context.modules.storefront.customizer.template
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.control.validate.ValidationComponentInterface [ValidationComponentInterface])
(import views.business.context.modules.storefront.HttpStoreComponentView [HttpStoreComponentView])
;Sets Template Type
(defclass [java_inherited_overloads] InsertCustomizerValidationView [#* (java_bases HttpStoreComponentView ValidationComponentInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "viewName" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "viewName" (vars self))
      (setv self.viewName None))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.communication.http.request.RequestParams [RequestParams])
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "View Name: " (if (is-not (setx _js (transformInfoInterface.getName)) None) _js "null")) self self.commonStrings.CONSTRUCTOR))
    (setv requestHashMap (. (RequestParams (self.getPageContext)) (toHashMap)))
    (setv self.viewName (requestHashMap.get (. (TransformInfoData.getInstance) NAME)))
    None)
  (defn isValid [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder [TransformInfoEntityBuilder])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.visual.transform.TransformFactory [TransformFactory])
    (import org.allbinary.logic.visual.transform.TransformInterface [TransformInterface])
    (import org.allbinary.logic.visual.transform.info.GeneratorTransformInfoData [GeneratorTransformInfoData])
    (import org.allbinary.logic.visual.transform.info.TransformInfo [TransformInfo])
    (import org.allbinary.logic.visual.transform.info.TransformInfosData [TransformInfosData])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import views.business.context.modules.storefront.customizer.template.objectConfig.InsertTemplateCustomizerTransformInfoObjectConfig [InsertTemplateCustomizerTransformInfoObjectConfig])
    (import views.business.context.modules.storefront.customizer.template.objectConfig.NoTemplateTransformInfoObjectConfig [NoTemplateTransformInfoObjectConfig])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF "Started Validation" self self.commonStrings.IS_VALID))
      (setv isValid True)
      (if (. (StringValidationUtil.getInstance) (isEmpty self.viewName))
        (setv isValid False)
        (do
          (setv objectConfig (NoTemplateTransformInfoObjectConfig (self.getTransformInfoInterface) (. (self.getTransformInfoInterface) (getObjectConfigInterface) (toXmlDoc))))
          (setv componentVector (objectConfig.getGroupTransforms))
          (setv size (componentVector.size))
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
            (setv stringBuffer (StringMaker))
            (stringBuffer.append "Pointing ")
            (stringBuffer.appendint (componentVector.size))
            (stringBuffer.append " Components")
            (self.logUtil.putF (str stringBuffer) self self.commonStrings.IS_VALID))
          (for [index (range 0 size)]
            (setv transformInfo (componentVector.get index))
            (setv transformInfoName (transformInfo.getName))
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
              (self.logUtil.putF (+ "Setting Template Component with ViewName: " (if (is-not transformInfoName None) transformInfoName "null")) self self.commonStrings.IS_VALID))
            (setv componentInterface (. (TransformFactory.getInstance) (getInstance self.abeClientInformation transformInfoName (self.getTransformInfoInterface))))
            (setv templateViewObjectConfig (InsertTemplateCustomizerTransformInfoObjectConfig (componentInterface.getTransformInfoInterface) (. (componentInterface.getTransformInfoInterface) (getObjectConfigInterface) (toXmlDoc))))
            (setv storeName (. (self.getTransformInfoInterface) (getStoreName)))
            (setv endIndex (+ (self.viewName.find storeName) (len storeName)))
            (setv storePrepend (java_substring self.viewName 0 endIndex))
            (setv viewNamePostfix (java_substring self.viewName endIndex (len self.viewName)))
            (setv newViewNameStringBuffer (StringMaker))
            (newViewNameStringBuffer.append storePrepend)
            (setv commonSeps (CommonSeps.getInstance))
            (setv transformInfosData (TransformInfosData.getInstance))
            (cond
              (>= (transformInfoName.find transformInfosData.SMALL_PREVIEW) 0)
                (do
                  (newViewNameStringBuffer.append commonSeps.SPACE)
                  (newViewNameStringBuffer.append transformInfosData.SMALL_PREVIEW))
              (>= (transformInfoName.find transformInfosData.PREVIEW) 0)
                (do
                  (newViewNameStringBuffer.append commonSeps.SPACE)
                  (newViewNameStringBuffer.append transformInfosData.PREVIEW)))
            (newViewNameStringBuffer.append commonSeps.SPACE)
            (newViewNameStringBuffer.append viewNamePostfix)
            (when (>= (transformInfoName.find GeneratorTransformInfoData.NAME) 0)
              (newViewNameStringBuffer.append commonSeps.SPACE)
              (newViewNameStringBuffer.append GeneratorTransformInfoData.NAME))
            (setv newViewName (str newViewNameStringBuffer))
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
              (setv stringBuffer (StringMaker))
              (stringBuffer.append "Template Component: ")
              (stringBuffer.append transformInfoName)
              (stringBuffer.append "\n Now Pointing To View Name: ")
              (stringBuffer.append newViewName)
              (self.logUtil.putF (str stringBuffer) self self.commonStrings.IS_VALID))
            (templateViewObjectConfig.set newViewName)
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
              (setv stringBuffer (StringMaker))
              (stringBuffer.append "Template Component: ")
              (stringBuffer.append transformInfoName)
              (stringBuffer.append "\n with ObjectConfig: ")
              (stringBuffer.append (str templateViewObjectConfig))
              (self.logUtil.putF (str stringBuffer) self self.commonStrings.IS_VALID))
            (. (componentInterface.getTransformInfoInterface) (setObjectConfigInterface templateViewObjectConfig))
            (setv updatedTransformInfoHashMap (. (componentInterface.getTransformInfoInterface) (toHashMap)))
            (. (TransformInfoEntityBuilder.getInstance) (update updatedTransformInfoHashMap)))))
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
      (stringBuffer.append "Error: Template Name Is Empty.")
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
  (defn view [self]
    (import views.ValidationOnlyTempUtil [ValidationOnlyTempUtil])
    (return (. (ValidationOnlyTempUtil.getInstance) (view self))))
  (defn getTransformInfoInterface [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (return (java_super_call (super) "getTransformInfoInterface"))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder import TransformInfoEntityBuilder
; from org.allbinary.logic.communication.http.request.RequestParams import RequestParams
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.visual.transform.TransformFactory import TransformFactory
; from org.allbinary.logic.visual.transform.TransformInterface import TransformInterface
; from org.allbinary.logic.visual.transform.info.GeneratorTransformInfoData import GeneratorTransformInfoData
; from org.allbinary.logic.visual.transform.info.TransformInfo import TransformInfo
; from org.allbinary.logic.visual.transform.info.TransformInfoData import TransformInfoData
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.visual.transform.info.TransformInfosData import TransformInfosData
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from views.business.context.modules.storefront.customizer.template.objectConfig.InsertTemplateCustomizerTransformInfoObjectConfig import InsertTemplateCustomizerTransformInfoObjectConfig
; from views.business.context.modules.storefront.customizer.template.objectConfig.NoTemplateTransformInfoObjectConfig import NoTemplateTransformInfoObjectConfig
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from views.ValidationOnlyTempUtil import ValidationOnlyTempUtil

