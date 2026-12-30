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
(defclass [java_inherited_overloads] InsertThemeValidationView [#* (java_bases ThemeCustomizerView ValidationComponentInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "requestHashMap" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "requestHashMap" (vars self))
      (setv self.requestHashMap None))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.logic.communication.http.request.NameSpaceRequestParams [NameSpaceRequestParams])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF self.commonStrings.CONSTRUCTOR self "started"))
    (setv self.requestHashMap (. (NameSpaceRequestParams (self.getPageContext)) (toHashMap)))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF self.commonStrings.CONSTRUCTOR self "begin loading theme"))
    None)
  (defn toXmlDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn isValid [self]
    (import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
    (import org.allbinary.logic.visual.theme.ThemeValidation [ThemeValidation])
    (import views.business.context.modules.storefront.customizer.CustomizerUtil [CustomizerUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv isValid True)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF "Started Validation" self self.commonStrings.IS_VALID))
      (setv themeValidation (ThemeValidation (self.getTransformInfoInterface) self.requestHashMap))
      (when (= (java_predicate themeValidation "isValid") False)
        (setv isValid False))
      (setv self.validationInterface (themeValidation.getCssStyleValidation))
      (setv isValid (java_predicate self.validationInterface "isValid"))
      (when (= isValid True)
        (. (CustomizerUtil.getInstance) (insert (self.getTransformInfoInterface) self.validationInterface)))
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
    (import views.business.context.modules.storefront.customizer.StoreCustomizerComponentUtil [StoreCustomizerComponentUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (return (. (StoreCustomizerComponentUtil.getInstance) (generate self.abeClientInformation (self.getTransformInfoInterface))))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "view()" e))
        (raise e)))
    None)
  (defn getTransformInfoInterface [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (return (java_super_call (super) "getTransformInfoInterface"))))

; from java.util.HashMap import HashMap
; from org.allbinary.data.tree.dom.DomNodeInterface import DomNodeInterface
; from org.allbinary.logic.communication.http.request.NameSpaceRequestParams import NameSpaceRequestParams
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.visual.theme.ThemeValidation import ThemeValidation
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from views.business.context.modules.storefront.customizer.CustomizerUtil import CustomizerUtil
; from views.business.context.modules.storefront.customizer.StoreCustomizerComponentUtil import StoreCustomizerComponentUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

