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
; package org.allbinary.data.tables.user.commerce.money.payment.gateway
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.data.tables.BasicDataTableInterface [BasicDataTableInterface])
; Java interface
(defclass [java_inherited_overloads] PaymentGatewayEntityInterface [BasicDataTableInterface]
  (defn getPaymentGatewayInterface [self storeName paymentType]
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface [PaymentGatewayInterface])
    (import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType [BasicPaymentType])
    (raise (NotImplementedError)))
  (defn findPaymentTypeVectorByStore [self storeName]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn remove [self storeName paymentType]
    (import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType [BasicPaymentType])
    (raise (NotImplementedError)))
  (defn add [self paymentGatewayInterface]
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface [PaymentGatewayInterface])
    (raise (NotImplementedError)))
  (defn update [self paymentGatewayInterface]
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface [PaymentGatewayInterface])
    (raise (NotImplementedError))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface import PaymentGatewayInterface
; from org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType import BasicPaymentType

