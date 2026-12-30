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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.visual.transform.info.TransformInfoHttpComposite [TransformInfoHttpComposite])
(defclass [java_inherited_overloads] PaymentGatewayViewAbstract [TransformInfoHttpComposite]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "paymentGatewayPrimaryKey" None))
    None)
  (defn _init_fields [self]
    (when (not-in "paymentGatewayPrimaryKey" (vars self))
      (setv self.paymentGatewayPrimaryKey None))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    (self.getFormData (. (self.getPageContext) (getRequest)))
    None)
  (defn getFormData [self #^ HttpServletRequest request]
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPrimaryKey [PaymentGatewayPrimaryKey])
    (setv storeName (. (self.getWeblisketSession) (getStoreName)))
    (setv gatewayName (request.getParameter (str PaymentGatewayData.NAME)))
    (self.setPaymentGatewayPrimaryKey (PaymentGatewayPrimaryKey storeName gatewayName))
    None)
  (defn getPaymentGatewayPrimaryKey [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPrimaryKey [PaymentGatewayPrimaryKey])
    (return self.paymentGatewayPrimaryKey))
  (defn setPaymentGatewayPrimaryKey [self #^ PaymentGatewayPrimaryKey paymentGatewayPrimaryKey]
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPrimaryKey [PaymentGatewayPrimaryKey])
    (setv self.paymentGatewayPrimaryKey paymentGatewayPrimaryKey)
    None))

; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData import PaymentGatewayData
; from org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPrimaryKey import PaymentGatewayPrimaryKey
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface

