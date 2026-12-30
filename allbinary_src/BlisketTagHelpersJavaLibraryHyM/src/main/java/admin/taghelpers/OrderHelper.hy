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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import admin.taghelpers.TagHelper [TagHelper])
(defclass [java_inherited_overloads] OrderHelper [TagHelper]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "weblisketSession" None))
    (. (vars self) (setdefault "storeFrontInterface" None))
    (. (vars self) (setdefault "propertiesHashMap" None))
    (. (vars self) (setdefault "pageContext" None))
    (. (vars self) (setdefault "request" None))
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
    None)
  (defn __init__ [self #^ HashMap propertiesHashMap #^ PageContext pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSession [WeblisketSession])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.propertiesHashMap propertiesHashMap)
    (setv self.pageContext pageContext)
    (setv self.request (pageContext.getRequest))
    (setv storeName (propertiesHashMap.get (. (StoreFrontData.getInstance) NAME)))
    (when (not (. (StringValidationUtil.getInstance) (isEmpty storeName)))
      (setv self.storeFrontInterface (StoreFrontFactory.getInstance storeName)))
    (setv self.weblisketSession (WeblisketSession self.propertiesHashMap self.pageContext))
    None)
  (defn setPaymentGateway [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.user.commerce.inventory.order.OrderInterface [OrderInterface])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface [PaymentGatewayInterface])
    (import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType [BasicPaymentType])
    (import org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntity [PaymentGatewayEntity])
    (import org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory [PaymentGatewayEntityFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv paymentGatewayBoolean False)
      (setv orderInterface (self.weblisketSession.getOrder))
      (setv requestPaymentGateway (self.request.getParameter (str PaymentGatewayData.NAME)))
      (when (not (. (StringValidationUtil.getInstance) (isEmpty requestPaymentGateway)))
        (self.weblisketSession.setPaymentMethod requestPaymentGateway)
        (orderInterface.setPaymentMethod requestPaymentGateway)
        (setv paymentGatewayBoolean True))
      (setv paymentGatewayEntityInterface (PaymentGatewayEntityFactory.getInstance))
      (setv paymentTypeVector (paymentGatewayEntityInterface.findPaymentTypeVectorByStore (self.weblisketSession.getStoreName)))
      (when (= (paymentTypeVector.size) 1)
        (setv paymentType (paymentTypeVector.get 0))
        (setv paymentGatewayInterface (paymentGatewayEntityInterface.getPaymentGatewayInterface (self.weblisketSession.getStoreName) paymentType))
        (setv paymentGateway (paymentGatewayInterface.getName))
        (self.weblisketSession.setPaymentMethod paymentGateway)
        (orderInterface.setPaymentMethod paymentGateway)
        (setv paymentGatewayBoolean True))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (setv stringBuffer (StringMaker))
        (stringBuffer.append "Successfully set PaymentGateway Order: ")
        (stringBuffer.append (orderInterface.getId))
        (stringBuffer.append " to: ")
        (stringBuffer.append (orderInterface.getPaymentMethod))
        (self.logUtil.putF (str stringBuffer) self "setPaymentGateway()"))
      (return paymentGatewayBoolean)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Failed to set PaymentGateway for Order: ")
          (try
            (setv orderInterface (self.weblisketSession.getOrder))
            (when (is-not orderInterface None)
              (stringBuffer.append (orderInterface.getId))
              (stringBuffer.append " to: ")
              (stringBuffer.append (orderInterface.getPaymentMethod)))
            (except [ex Exception]
              (stringBuffer.append " Exception Getting")))
          (self.logUtil.put (str stringBuffer) self "setPaymentGateway()" e))
        (return False)))
    None)
  (defn process [self]
    (import org.allbinary.business.user.commerce.inventory.order.Order [Order])
    (import org.allbinary.business.user.commerce.inventory.order.OrderInterface [OrderInterface])
    (import org.allbinary.business.user.commerce.inventory.order.OrderProcessorUtil [OrderProcessorUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv order (self.weblisketSession.getOrder))
      (order.setStoreName (self.storeFrontInterface.getName))
      (setv result (. (OrderProcessorUtil.getInstance) (process (self.weblisketSession.getUserName) order)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF (+ "Successfully Processed Order: " (if (is-not result None) result "null")) self "processOrder()"))
      (return result)
      (except [e Exception]
        (setv stringBuffer (StringMaker))
        (stringBuffer.append "Failed to Process Order: ")
        (try
          (stringBuffer.append (. (self.weblisketSession.getOrder) (getId)))
          (except [ex Exception]
            (stringBuffer.append " Exception Getting Id")))
        (setv error (str stringBuffer))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e))
        (return error)))
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.commerce.inventory.order.Order import Order
; from org.allbinary.business.user.commerce.inventory.order.OrderInterface import OrderInterface
; from org.allbinary.business.user.commerce.inventory.order.OrderProcessorUtil import OrderProcessorUtil
; from org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData import PaymentGatewayData
; from org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface import PaymentGatewayInterface
; from org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType import BasicPaymentType
; from org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntity import PaymentGatewayEntity
; from org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory import PaymentGatewayEntityFactory
; from org.allbinary.logic.communication.http.request.session.WeblisketSession import WeblisketSession
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

