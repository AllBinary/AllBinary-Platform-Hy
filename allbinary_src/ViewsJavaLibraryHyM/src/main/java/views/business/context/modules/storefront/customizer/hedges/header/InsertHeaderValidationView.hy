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
; package views.business.context.modules.storefront.customizer.hedges.header
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.control.validate.ValidationComponentInterface [ValidationComponentInterface])
(import views.business.context.modules.storefront.customizer.hedges.header.TopBarView [TopBarView])
(defclass [java_inherited_overloads] InsertHeaderValidationView [#* (java_bases TopBarView ValidationComponentInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "LOGOPATH" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.LOGOPATH "logo/")
    None)
  (defn __init__ [self transformInfoInterface]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.communication.http.request.MultipartRequestParams [MultipartRequestParams])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingValidation [HeadingValidation])
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData [LogoData])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    (setv multipartRequestHashMap (. (MultipartRequestParams (self.getPageContext)) (toHashMap)))
    (setv storeFrontInterface (StoreFrontFactory.getInstance (. (self.getWeblisketSession) (getStoreName))))
    (setv fullPath (+ (str (+ (URLGLOBALS.getWebappPath) (storeFrontInterface.getCurrentHostNamePath))) self.LOGOPATH))
    (multipartRequestHashMap.put (. (LogoData.getInstance) IMAGEPATH) fullPath)
    (setv self.heading (HeadingValidation multipartRequestHashMap))
    None)
  (defn toXmlDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn isValid [self]
    (import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
    (import views.business.context.modules.storefront.customizer.CustomizerUtil [CustomizerUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF "topbarValidation" self self.commonStrings.IS_VALID))
      (setv isValid (java_predicate self.heading "isValid"))
      (when (= isValid True)
        (. (CustomizerUtil.getInstance) (insert (self.getTransformInfoInterface) self)))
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
      (stringBuffer.append (self.heading.validationInfo))
      (return (str stringBuffer))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put "Failed to generate validation error info" self "validationInfo()" e))
        (return "Error Getting Validation Info")))
    None)
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn getTransformInfoInterface [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (return (java_super_call (super) "getTransformInfoInterface"))))

; from java.util.HashMap import HashMap
; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.data.tree.dom.DomNodeInterface import DomNodeInterface
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.communication.http.request.MultipartRequestParams import MultipartRequestParams
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.visual.transform.template.customizer.hedges.heading.HeadingValidation import HeadingValidation
; from org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData import LogoData
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from views.business.context.modules.storefront.customizer.CustomizerUtil import CustomizerUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

