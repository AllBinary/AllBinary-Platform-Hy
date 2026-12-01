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
; Java interface
(import __future__ [annotations])
(defclass PaymentTransactionInterfaceFactoryInterface []
  (defn getInstance [self orderHistory]
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistory [OrderHistory])
    (raise (NotImplementedError)))
  (defn getSaleTransaction [self tenderType]
    (import org.allbinary.business.user.commerce.money.payment.types.TenderType [TenderType])
    (raise (NotImplementedError)))
  (defn getCreditTransaction [self tenderType]
    (import org.allbinary.business.user.commerce.money.payment.types.TenderType [TenderType])
    (raise (NotImplementedError)))
  (defn getAuthorizationTransaction [self tenderType]
    (import org.allbinary.business.user.commerce.money.payment.types.TenderType [TenderType])
    (raise (NotImplementedError)))
  (defn getCaptureDelayedTransaction [self tenderType]
    (import org.allbinary.business.user.commerce.money.payment.types.TenderType [TenderType])
    (raise (NotImplementedError)))
  (defn getVoidTransaction [self tenderType]
    (import org.allbinary.business.user.commerce.money.payment.types.TenderType [TenderType])
    (raise (NotImplementedError)))
  (defn getInquiryTransaction [self tenderType]
    (import org.allbinary.business.user.commerce.money.payment.types.TenderType [TenderType])
    (raise (NotImplementedError))))

; from org.allbinary.business.user.commerce.inventory.order.OrderHistory import OrderHistory
; from org.allbinary.business.user.commerce.money.payment.types.TenderType import TenderType

