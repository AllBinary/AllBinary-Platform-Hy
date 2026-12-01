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
; Java interface
(import __future__ [annotations])
(defclass PaymentProcessorInterfaceFactoryInterface []
  (defn getInstance [self transformInfoInterface paymentTransactionInterface]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterface [PaymentTransactionInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (raise (NotImplementedError))))

; from org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterface import PaymentTransactionInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface

