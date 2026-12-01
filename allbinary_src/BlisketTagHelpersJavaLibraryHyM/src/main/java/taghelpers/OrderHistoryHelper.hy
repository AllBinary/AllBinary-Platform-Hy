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
; package taghelpers
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import admin.taghelpers.TagHelper [TagHelper])
(defclass [java_inherited_overloads] OrderHistoryHelper [TagHelper]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "weblisketSession" None))
    (. (vars self) (setdefault "storeFrontInterface" None))
    (. (vars self) (setdefault "propertiesHashMap" None))
    (. (vars self) (setdefault "pageContext" None))
    (. (vars self) (setdefault "request" None))
    (. (vars self) (setdefault "streetAddress" None))
    (. (vars self) (setdefault "id" None))
    (. (vars self) (setdefault "groupId" None))
    (. (vars self) (setdefault "status" None))
    (. (vars self) (setdefault "newStatus" None))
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
    (when (not-in "streetAddress" (vars self))
      (setv self.streetAddress None))
    (when (not-in "id" (vars self))
      (setv self.id None))
    (when (not-in "groupId" (vars self))
      (setv self.groupId None))
    (when (not-in "status" (vars self))
      (setv self.status None))
    (when (not-in "newStatus" (vars self))
      (setv self.newStatus None))
    None)
  (defn __init__ [self propertiesHashMap pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.propertiesHashMap propertiesHashMap)
    (setv self.pageContext pageContext)
    (setv self.request (pageContext.getRequest))
    (setv storeName (propertiesHashMap.get (. (StoreFrontData.getInstance) NAME)))
    (setv self.newStatus (propertiesHashMap.get OrderHistoryData.STATUS))
    (when (is-not storeName None)
      (setv self.storeFrontInterface (StoreFrontFactory.getInstance storeName)))
    (self.getFormData)
    None)
  (defn getFormData [self]
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.shipping.ShippingMethodData [ShippingMethodData])
    (setv self.id (self.request.getParameter OrderData.ID))
    (setv self.groupId (self.request.getParameter ShippingMethodData.GROUP))
    (when (is self.newStatus None)
      (setv self.newStatus (self.request.getParameter OrderHistoryData.STATUS)))
    None)
  (defn setOrderStatus [self]
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryFactory [OrderHistoryFactory])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryInterface [OrderHistoryInterface])
    (import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory [OrderHistoryEntityFactory])
    (import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityInterface [OrderHistoryEntityInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success (+ "Status successfully set to: " self.status))
      (setv orderReviewInterface (OrderHistoryFactory.getInstance self.id))
      (setv status (orderReviewInterface.getStatus))
      (cond
        (= (- (> status OrderHistoryData.CANCELLED) (< status OrderHistoryData.CANCELLED)) 0)
          (return (+ "Order " self.id " Already Cancelled<br/>"))
        (= (- (> status OrderHistoryData.SHIPPED) (< status OrderHistoryData.SHIPPED)) 0)
          (return (+ "Order " self.id " Already Shipped. You can't cancel a shipped order.<br/>"))
        (= (- (> status OrderHistoryData.PREPROCESSING) (< status OrderHistoryData.PREPROCESSING)) 0)
          (return (+ "Order " self.id " has been cancelled.<br/>"))
        (= (- (> status OrderHistoryData.PARTIALLYSHIPPED) (< status OrderHistoryData.PARTIALLYSHIPPED)) 0)
          (return (+ "Order " self.id " Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>"))
        (= (- (> status OrderHistoryData.PROCESSING) (< status OrderHistoryData.PROCESSING)) 0)
          (do
            (setv orderHistoryEntityInterface (OrderHistoryEntityFactory.getInstance))
            (orderHistoryEntityInterface.setStatus self.id self.newStatus)
            (return (+ "Order " self.id " has been cancelled.<br/>"))))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "setOrderStatus()"))
      (return "Error Setting Order Status")
      (except [e Exception]
        (setv error "Failed to set order status")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "setOrderStatus()" e))
        (return (+ error "<br/>" "Exception: " (str e) "<br/>"))))
    None))

; from java.util.HashMap import HashMap
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.address.StreetAddress import StreetAddress
; from org.allbinary.business.user.commerce.inventory.order.OrderData import OrderData
; from org.allbinary.business.user.commerce.inventory.order.OrderHistoryData import OrderHistoryData
; from org.allbinary.business.user.commerce.inventory.order.OrderHistoryFactory import OrderHistoryFactory
; from org.allbinary.business.user.commerce.inventory.order.OrderHistoryInterface import OrderHistoryInterface
; from org.allbinary.business.user.commerce.shipping.ShippingMethodData import ShippingMethodData
; from org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory import OrderHistoryEntityFactory
; from org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityInterface import OrderHistoryEntityInterface
; from org.allbinary.logic.communication.http.request.session.WeblisketSession import WeblisketSession
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

