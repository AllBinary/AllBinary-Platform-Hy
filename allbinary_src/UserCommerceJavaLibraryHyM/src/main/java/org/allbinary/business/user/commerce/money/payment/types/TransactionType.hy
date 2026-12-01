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
; package org.allbinary.business.user.commerce.money.payment.types
(import __future__ [annotations])
(defclass TransactionType []
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    None)
  (defn __init__ [self name]
    (__class__._init_fields self)
    (setv self.name name)
    None)
  (defn isEqual [self transactionType]
    (if (= (- (> (str self) (str transactionType)) (< (str self) (str transactionType))) 0)
      (return True)
      (return False))
    None)
  (defn toString [self]
    (return self.name))
  (defn __str__ [self]
    (return (self.toString))))


