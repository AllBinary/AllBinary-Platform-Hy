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
; package views.admin.payment.gateway
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import views.admin.payment.gateway.PaymentGatewayViewAbstract [PaymentGatewayViewAbstract])
(defclass [java_inherited_overloads] GatewayView [PaymentGatewayViewAbstract]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    None)
  (defn getFormData [self #^ HttpServletRequest request]
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (java_super_call (super) "getFormData" request)
    (when (. (StringValidationUtil.getInstance) (isEmpty (. (self.getPaymentGatewayPrimaryKey) (getName))))
      (. (self.getPaymentGatewayPrimaryKey) (setName (. (self.getWeblisketSession) (getPaymentMethod)))))
    None)
  (defn view [self]
    (import views.admin.payment.gateway.PaymentGatewayComponent [PaymentGatewayComponent])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface [PaymentGatewayInterface])
    (import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil [BasicPaymentTypeUtil])
    (import org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory [PaymentGatewayEntityFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv paymentGatewayInterface (. (PaymentGatewayEntityFactory.getInstance) (getPaymentGatewayInterface (. (self.getPaymentGatewayPrimaryKey) (getStoreName)) (. (BasicPaymentTypeUtil.getInstance) (get (. (self.getPaymentGatewayPrimaryKey) (getName)))))))
      (return (. (PaymentGatewayComponent (self.getTransformInfoInterface) paymentGatewayInterface) (view)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "edit()" e))
        (raise e)))
    None))

; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface import PaymentGatewayInterface
; from org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil import BasicPaymentTypeUtil
; from org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory import PaymentGatewayEntityFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

