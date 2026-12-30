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
(defclass [java_inherited_overloads] OrderHistoryRequestHelper [TagHelper]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "abeClientInformation" None))
    (. (vars self) (setdefault "request" None))
    (. (vars self) (setdefault "id" None))
    (. (vars self) (setdefault "groupId" None))
    (. (vars self) (setdefault "status" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory [ServiceClientInformationInterfaceFactory])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
    (when (not-in "request" (vars self))
      (setv self.request None))
    (when (not-in "id" (vars self))
      (setv self.id None))
    (when (not-in "groupId" (vars self))
      (setv self.groupId None))
    (when (not-in "status" (vars self))
      (setv self.status None))
    None)
  (defn __init__ [self #^ HashMap hashMap #^ PageContext pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.request (pageContext.getRequest))
    (self.getFormData)
    None)
  (defn getFormData [self]
    (import org.allbinary.business.user.commerce.inventory.order.OrderData [OrderData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.shipping.ShippingMethodData [ShippingMethodData])
    (setv self.id (self.request.getParameter OrderData.ID))
    (setv self.groupId (self.request.getParameter ShippingMethodData.GROUP))
    (setv self.status (self.request.getParameter OrderHistoryData.STATUS))
    None)
  (defn setOrderStatus_j0 [self]
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory [OrderHistoryEntityFactory])
    (import org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntityFactory [OrderItemsEntityFactory])
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (!= (java_compare_to self.groupId (. (CommonPhoneStrings.getInstance) ZERO)) 0)
        (if (. (OrderItemsEntityFactory.getInstance) (isEverythingShipped self.id))
          (setv self.status OrderHistoryData.SHIPPED)
          (setv self.status OrderHistoryData.PARTIALLYSHIPPED)))
      (setv success (+ "Status successfully set to: " (if (is-not self.status None) self.status "null")))
      (. (OrderHistoryEntityFactory.getInstance) (setStatus self.id self.status))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF "Success" self "setOrderStatus()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to set order status")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "setOrderStatus()" e))
        (return error)))
    None)
  (defn setOrderStatus_j1 [self #^ str newStatus]
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistory [OrderHistory])
    (import org.allbinary.business.user.commerce.inventory.order.status.OrderStatusEmail [OrderStatusEmail])
    (import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory [OrderHistoryEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (is newStatus None)
        (setv newStatus self.status))
      (setv success (+ "Status successfully set to: " (if (is-not newStatus None) newStatus "null")))
      (. (OrderHistoryEntityFactory.getInstance) (setStatus self.id newStatus))
      (setv orderHistory (. (OrderHistoryEntityFactory.getInstance) (getOrder self.id)))
      (. (OrderStatusEmail self.abeClientInformation orderHistory) (process))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF "Success" self "setOrderStatus()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to view order table")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "setOrderStatus(newStatus)" e))
        (return error)))
    None)
  (defn setOrderStatus [self #* args]
    (setv implementation (__class__.__dict__.get (+ "setOrderStatus_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (setOrderStatus #* args)))))

; from java.util.HashMap import HashMap
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.user.commerce.inventory.order.OrderData import OrderData
; from org.allbinary.business.user.commerce.inventory.order.OrderHistory import OrderHistory
; from org.allbinary.business.user.commerce.inventory.order.OrderHistoryData import OrderHistoryData
; from org.allbinary.business.user.commerce.inventory.order.status.OrderStatusEmail import OrderStatusEmail
; from org.allbinary.business.user.commerce.shipping.ShippingMethodData import ShippingMethodData
; from org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory import OrderHistoryEntityFactory
; from org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntityFactory import OrderItemsEntityFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory import ServiceClientInformationInterfaceFactory
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

