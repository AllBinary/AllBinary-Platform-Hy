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
; package admin.taghelpers
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import admin.taghelpers.TagHelper [TagHelper])
(defclass [java_inherited_overloads] ShippingHelper [TagHelper]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "weblisketSession" None))
    (. (vars self) (setdefault "storeFrontInterface" None))
    (. (vars self) (setdefault "propertiesHashMap" None))
    (. (vars self) (setdefault "pageContext" None))
    (. (vars self) (setdefault "request" None))
    (. (vars self) (setdefault "shippingType" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "weblisketSession" (vars self))
      (setv self.weblisketSession None))
    (when (not-in "storeFrontInterface" (vars self))
      (setv self.storeFrontInterface None))
    (when (not-in "propertiesHashMap" (vars self))
      (setv self.propertiesHashMap None))
    (when (not-in "pageContext" (vars self))
      (setv self.pageContext None))
    (when (not-in "request" (vars self))
      (setv self.request None))
    (when (not-in "shippingType" (vars self))
      (setv self.shippingType None))
    None)
  (defn __init__ [self #^ HashMap hashMap #^ PageContext pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSession [WeblisketSession])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.pageContext pageContext)
    (setv self.request (pageContext.getRequest))
    (setv storeName (hashMap.get (. (StoreFrontData.getInstance) NAME)))
    (when (is-not storeName None)
      (setv self.storeFrontInterface (StoreFrontFactory.getInstance storeName)))
    (setv self.weblisketSession (WeblisketSession hashMap pageContext))
    (self.getFormData)
    None)
  (defn getFormData [self]
    (import org.allbinary.business.user.commerce.shipping.ShippingMethodData [ShippingMethodData])
    (setv self.shippingType (self.request.getParameter ShippingMethodData.NAME))
    None)
  (defn setShippingType [self]
    (import org.allbinary.business.user.commerce.inventory.order.OrderInterface [OrderInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Successfully Set Shipping Type")
      (setv order (self.weblisketSession.getOrder))
      (order.setShippingMethod self.shippingType)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "setShippingType()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to view Shipping Type")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "setShippingType()" e))
        (return error)))
    None))

; from java.util.HashMap import HashMap
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.commerce.inventory.order.OrderInterface import OrderInterface
; from org.allbinary.business.user.commerce.shipping.ShippingMethodData import ShippingMethodData
; from org.allbinary.logic.communication.http.request.session.WeblisketSession import WeblisketSession
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

