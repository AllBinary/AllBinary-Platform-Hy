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
; package views.generic.address.shipping
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(import views.business.context.modules.storefront.HttpStoreComponentView [HttpStoreComponentView])
(defclass [java_inherited_overloads] ShippingAddressView [#* (java_bases HttpStoreComponentView DomNodeInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "request" None))
    (. (vars self) (setdefault "streetAddress" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "request" (vars self))
      (setv self.request None))
    (when (not-in "streetAddress" (vars self))
      (setv self.streetAddress None))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface [TransformInfoHttpInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    (setv httpTransformInfoInterface (self.getTransformInfoInterface))
    (setv self.request (. (httpTransformInfoInterface.getPageContext) (getRequest)))
    None)
  (defn getRequest [self]
    (return self.request))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv formNode (document.createElement StreetAddressData.FORM))
      (formNode.appendChild (self.streetAddress.toXmlNode document))
      (return formNode)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) XSLLOGGINGERROR))
          (self.logUtil.put self.commonStrings.FAILURE self "toXmlNode" e))
        (raise e)))
    None)
  (defn addDomNodeInterfaces [self]
    (import views.generic.address.StatesView [StatesView])
    (self.addDomNodeInterface self)
    (self.addDomNodeInterface (StatesView))
    None)
  (defn view [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (self.addDomNodeInterfaces)
      (return (java_super_call (super) "view"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "view()" e))
        (raise e)))
    None))

; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.allbinary.business.user.address.StreetAddress import StreetAddress
; from org.allbinary.business.user.address.StreetAddressData import StreetAddressData
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface import TransformInfoHttpInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from views.generic.address.StatesView import StatesView
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

