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
; package org.allbinary.data.tables.user.commerce.money.payment.transaction
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.data.tables.BasicDataTableInterface [BasicDataTableInterface])
; Java interface
(defclass [java_inherited_overloads] TransactionResultEntityInterface [BasicDataTableInterface]
  (defn getTransactionResultInterface [self orderNumber]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResultInterface [TransactionResultInterface])
    (raise (NotImplementedError)))
  (defn remove [self userName orderNumber]
    (raise (NotImplementedError)))
  (defn add [self userName orderNumber resultInterface]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResultInterface [TransactionResultInterface])
    (raise (NotImplementedError))))

; from org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResultInterface import TransactionResultInterface

