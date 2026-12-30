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
; package org.allbinary.business.user.commerce.money.payment.gateway.transaction
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PaymentTransactionInterfaceRequestFactory []
  (setv #^ PaymentTransactionInterfaceRequestFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn [staticmethod] getInstance_j0 []
    (return PaymentTransactionInterfaceRequestFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance_j1 [self #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactory [PaymentTransactionInterfaceFactory])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistory [OrderHistory])
    (import org.allbinary.business.user.commerce.inventory.order.OrderInterface [OrderInterface])
    (import org.allbinary.business.user.commerce.money.payment.Payment [Payment])
    (import org.allbinary.business.user.commerce.money.payment.types.TenderTypeFactory [TenderTypeFactory])
    (import org.allbinary.business.user.commerce.money.payment.types.TransactionTypeFactory [TransactionTypeFactory])
    (import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory [OrderHistoryEntityFactory])
    (import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityInterface [OrderHistoryEntityInterface])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSession [WeblisketSession])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface [TransformInfoHttpInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv httpTransformInfoInterface transformInfoInterface)
      (setv pageContext (httpTransformInfoInterface.getPageContext))
      (setv httpServletRequest (pageContext.getRequest))
      (setv command (httpServletRequest.getParameter GLOBALS2.ADMINCOMMAND))
      (if (and (is-not command None) (= (java_compare_to command GLOBALS2.AUTHORIZEFORMEVALBODYONERROR) 0))
        (return (self.generateFromTestData transformInfoInterface))
        (do
          (setv propertiesHashMap (httpTransformInfoInterface.getPropertiesHashMap))
          (setv weblisketSession (WeblisketSession propertiesHashMap pageContext))
          (setv storeFrontInterface (StoreFrontFactory.getInstance (weblisketSession.getStoreName)))
          (setv order (weblisketSession.getOrder))
          (setv orderId (order.getId))
          (setv orderHistoryEntityInterface (OrderHistoryEntityFactory.getInstance))
          (setv orderReview (orderHistoryEntityInterface.getOrder orderId))
          (setv orderPaymentInfo (orderReview.getPaymentInfo))
          (orderPaymentInfo.setTransactionType (str (. (TransactionTypeFactory.getInstance) SALE)))
          (orderPaymentInfo.setTenderType (str (. (TenderTypeFactory.getInstance) CREDITCARD)))
          (orderReview.setPaymentInfo orderPaymentInfo)
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PAYMENT))
            (self.logUtil.putF (orderReview.getId) self "getPaymentTransactionInterface()"))
          (setv paymentTransactionInterface (. (PaymentTransactionInterfaceFactory.getInstance) (getInstance orderReview)))
          (return paymentTransactionInterface)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PAYMENTERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getPaymentTransactionInterface()" e))
        (raise e)))
    None)
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args))))
  (defn generateFromTestData [self #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactory [PaymentTransactionInterfaceFactory])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (import org.allbinary.business.user.commerce.inventory.basket.Basket [Basket])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistory [OrderHistory])
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (import org.allbinary.business.user.commerce.money.payment.Payment [Payment])
    (import org.allbinary.business.user.commerce.money.payment.PaymentData [PaymentData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.data.generator.OrderIdGenerator [OrderIdGenerator])
    (import org.allbinary.logic.communication.http.request.session.WeblisketSession [WeblisketSession])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface [TransformInfoHttpInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv httpTransformInfoInterface transformInfoInterface)
      (setv propertiesHashMap (httpTransformInfoInterface.getPropertiesHashMap))
      (setv pageContext (httpTransformInfoInterface.getPageContext))
      (setv weblisketSession (WeblisketSession propertiesHashMap pageContext))
      (setv storeFrontInterface (StoreFrontFactory.getInstance (weblisketSession.getStoreName)))
      (setv httpServletRequest (pageContext.getRequest))
      (setv gatewayName (weblisketSession.getPaymentMethod))
      (when (. (StringValidationUtil.getInstance) (isEmpty gatewayName))
        (setv gatewayName (httpServletRequest.getParameter (str PaymentGatewayData.NAME))))
      (setv transactionType (httpServletRequest.getParameter PaymentData.TRANSACTIONTYPE))
      (setv tenderType (httpServletRequest.getParameter PaymentData.TENDERTYPE))
      (setv payment (Payment))
      (payment.setTransactionType transactionType)
      (payment.setTenderType tenderType)
      (setv orderReview (OrderHistory (Basket)))
      (orderReview.setStoreName (storeFrontInterface.getName))
      (orderReview.setPaymentMethod gatewayName)
      (orderReview.setUserName "testing")
      (setv orderId (httpServletRequest.getParameter "orderNumber"))
      (if (or (is orderId None) (= (java_compare_to orderId (. (StringUtil.getInstance) EMPTY_STRING)) 0))
        (do
          (setv orderId (. (OrderIdGenerator) (getNext)))
          (orderReview.setId orderId)
          (setv account (httpServletRequest.getParameter "account"))
          (setv expirationDate (httpServletRequest.getParameter "expirationDate"))
          (setv checkNumber (httpServletRequest.getParameter "checkNumber"))
          (setv driversLicense (httpServletRequest.getParameter "driversLicense"))
          (setv magneticInkCheckReader (httpServletRequest.getParameter "magneticInkCheckReader"))
          (setv aba (httpServletRequest.getParameter "aba"))
          (setv accountType (httpServletRequest.getParameter "accountType"))
          (setv name (httpServletRequest.getParameter "name"))
          (payment.setName name)
          (payment.setNumber account)
          (payment.setExpiration expirationDate)
          (payment.setCheckNumber checkNumber)
          (payment.setDriversLicense driversLicense)
          (payment.setMagneticInkCheckReader magneticInkCheckReader)
          (payment.setAba aba)
          (payment.setAccountType accountType)
          (setv street (httpServletRequest.getParameter "street"))
          (setv city (httpServletRequest.getParameter "city"))
          (setv state (httpServletRequest.getParameter "state"))
          (setv zip (httpServletRequest.getParameter "zip"))
          (setv streetAddress (StreetAddress))
          (streetAddress.setName name)
          (streetAddress.setStreet street)
          (streetAddress.setCity city)
          (streetAddress.setState state)
          (streetAddress.setCode zip)
          (setv email (httpServletRequest.getParameter "email"))
          (setv amount (httpServletRequest.getParameter "amount"))
          (orderReview.setTotal (Money amount))
          (orderReview.setBillingAddress streetAddress))
        (orderReview.setId orderId))
      (orderReview.setPaymentInfo payment)
      (setv paymentTransactionInterface (. (PaymentTransactionInterfaceFactory.getInstance) (getInstance orderReview)))
      (return paymentTransactionInterface)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PAYMENTERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "generatePaymentTransactionInterfaceFromTestData()" e))
        (raise e)))
    None))

; from java.util.HashMap import HashMap
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.address.StreetAddress import StreetAddress
; from org.allbinary.business.user.commerce.inventory.basket.Basket import Basket
; from org.allbinary.business.user.commerce.inventory.order.OrderHistory import OrderHistory
; from org.allbinary.business.user.commerce.inventory.order.OrderInterface import OrderInterface
; from org.allbinary.business.user.commerce.money.Money import Money
; from org.allbinary.business.user.commerce.money.payment.Payment import Payment
; from org.allbinary.business.user.commerce.money.payment.PaymentData import PaymentData
; from org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData import PaymentGatewayData
; from org.allbinary.business.user.commerce.money.payment.types.TenderTypeFactory import TenderTypeFactory
; from org.allbinary.business.user.commerce.money.payment.types.TransactionTypeFactory import TransactionTypeFactory
; from org.allbinary.data.generator.OrderIdGenerator import OrderIdGenerator
; from org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory import OrderHistoryEntityFactory
; from org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityInterface import OrderHistoryEntityInterface
; from org.allbinary.logic.communication.http.request.session.WeblisketSession import WeblisketSession
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface import TransformInfoHttpInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.globals.GLOBALS2 import GLOBALS2
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _PaymentTransactionInterfaceRequestFactory_instance []
  (return (PaymentTransactionInterfaceRequestFactory)))

(lazy_static PaymentTransactionInterfaceRequestFactory "instance" _PaymentTransactionInterfaceRequestFactory_instance)

