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
; package org.allbinary.business.user.commerce.money.payment.gateway
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactoryInterface [PaymentGatewayInterfaceFactoryInterface])
(defclass PaymentGatewayInterfaceFactory [PaymentGatewayInterfaceFactoryInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance_j1_1 [self #^ HttpServletRequest httpServletRequest]
    (import org.allbinary.logic.communication.http.request.RequestParams [RequestParams])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv commonStrings (CommonStrings.getInstance))
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PAYMENT))
        (self.logUtil.putF "Getting" self commonStrings.GET_INSTANCE))
      (return ((if (= (. (type self) __name__) "PaymentGatewayInterfaceFactory") (getattr self "getInstance_j1_3" self.getInstance) self.getInstance) (. (RequestParams httpServletRequest) (toHashMap))))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PAYMENTERROR))
          (self.logUtil.put commonStrings.EXCEPTION self "getInstance(HttpServletRequest)" e))
        (raise e)))
    None)
  (defn getInstance_j1_2 [self #^ BasicPaymentType paymentType]
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType [BasicPaymentType])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put (str PaymentGatewayData.NAME) (paymentType.getName))
    (return ((if (= (. (type self) __name__) "PaymentGatewayInterfaceFactory") (getattr self "getInstance_j1_3" self.getInstance) self.getInstance) hashMap)))
  (defn getInstance_j1_3 [self #^ HashMap hashMap]
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType [BasicPaymentType])
    (import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil [BasicPaymentTypeUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv commonStrings (CommonStrings.getInstance))
    (try
      (setv gatewayName (hashMap.get (str PaymentGatewayData.NAME)))
      (setv paymentType (. (BasicPaymentTypeUtil.getInstance) (get gatewayName)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PAYMENT))
        (self.logUtil.putF (+ "Getting PaymentGatewayInterface for PaymentType: " (if (is-not (setx _js (paymentType.getName)) None) _js "null") " with: " (java_str hashMap)) self commonStrings.GET_INSTANCE))
      (setv paymentGatewayInterfaceFactoryInterface (paymentType.getPaymentGatewayInterfaceFactoryInterface))
      (return (paymentGatewayInterfaceFactoryInterface.getInstance hashMap))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PAYMENTERROR))
          (self.logUtil.put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e))
        (raise e)))
    None)
  (defn getInstance [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "HttpServletRequest")))))
      (return ((. (get __class__.__dict__ "getInstance_j1_1") (__get__ self __class__)) #* args)))
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "BasicPaymentType")))))
      (return ((. (get __class__.__dict__ "getInstance_j1_2") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "getInstance_j1_3") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from java.util.HashMap import HashMap
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType import BasicPaymentType
; from org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil import BasicPaymentTypeUtil
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.http.request.RequestParams import RequestParams
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

