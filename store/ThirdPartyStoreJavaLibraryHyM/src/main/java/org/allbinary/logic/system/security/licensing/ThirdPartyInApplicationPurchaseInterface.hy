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
; package org.allbinary.logic.system.security.licensing
; Java interface
(import __future__ [annotations])
(defclass ThirdPartyInApplicationPurchaseInterface []
  (defn isPurchased [self lockableFeature]
    (raise (NotImplementedError)))
  (defn onCreate [self anyType stateObject]
    (raise (NotImplementedError)))
  (defn onDestroy [self]
    (raise (NotImplementedError)))
  (defn onStart [self]
    (raise (NotImplementedError)))
  (defn onActivityResult [self requestCode resultCode dataObject]
    (raise (NotImplementedError)))
  (defn onSaveInstanceState [self anyType]
    (raise (NotImplementedError)))
  (defn onStop [self]
    (raise (NotImplementedError)))
  (defn requestPurchase [self lockableFeature]
    (raise (NotImplementedError)))
  (defn requestReceipts [self]
    (raise (NotImplementedError)))
  (defn add [self lockableFeature]
    (raise (NotImplementedError)))
  (defn getUserName [self]
    (raise (NotImplementedError)))
  (defn isEnabled [self]
    (raise (NotImplementedError))))


