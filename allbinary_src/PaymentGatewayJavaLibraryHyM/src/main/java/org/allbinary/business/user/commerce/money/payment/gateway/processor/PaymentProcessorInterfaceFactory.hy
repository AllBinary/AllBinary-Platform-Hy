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
; package org.allbinary.business.user.commerce.money.payment.gateway.processor
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PaymentProcessorInterfaceFactory []
  (setv #^ PaymentProcessorInterfaceFactory instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance_j0 []
    (return PaymentProcessorInterfaceFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance_j1 [self #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterface [PaymentTransactionInterface])
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceRequestFactory [PaymentTransactionInterfaceRequestFactory])
    (import org.allbinary.business.user.commerce.money.payment.types.PaymentType [PaymentType])
    (import org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil [PaymentTypeUtil])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (with [(java_monitor self.lockObject)]
      (try
        (setv paymentTransactionInterface (. (PaymentTransactionInterfaceRequestFactory.getInstance) (getInstance transformInfoInterface)))
        (setv gatewayName (. (paymentTransactionInterface.getOrderHistory) (getPaymentMethod)))
        (when (not (. (StringValidationUtil.getInstance) (isEmpty gatewayName)))
          (setv paymentType (. (PaymentTypeUtil.getInstance) (get gatewayName)))
          (setv paymentProcessorInterfaceFactoryInterface (paymentType.getPaymentProcessorInterfaceFactoryInterface))
          (return (paymentProcessorInterfaceFactoryInterface.getInstance transformInfoInterface paymentTransactionInterface)))
        (raise (Exception "Error Getting PaymentProcessorInterface"))
        (except [e Exception]
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PAYMENTERROR))
            (setv commonStrings (CommonStrings.getInstance))
            (self.logUtil.put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e))
          (raise e))))
    None)
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterface import PaymentTransactionInterface
; from org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceRequestFactory import PaymentTransactionInterfaceRequestFactory
; from org.allbinary.business.user.commerce.money.payment.types.PaymentType import PaymentType
; from org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil import PaymentTypeUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from org.allbinary.thread.SynchObject import SynchObject
(defn _PaymentProcessorInterfaceFactory_instance []
  (return (PaymentProcessorInterfaceFactory)))

(lazy_static PaymentProcessorInterfaceFactory "instance" _PaymentProcessorInterfaceFactory_instance)

