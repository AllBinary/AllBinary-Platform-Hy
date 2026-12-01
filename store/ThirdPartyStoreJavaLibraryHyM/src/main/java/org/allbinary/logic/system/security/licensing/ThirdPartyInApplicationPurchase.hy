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
(import __future__ [annotations])
(import org.allbinary.logic.system.security.licensing.ThirdPartyInApplicationPurchaseInterface [ThirdPartyInApplicationPurchaseInterface])
(defclass ThirdPartyInApplicationPurchase [ThirdPartyInApplicationPurchaseInterface]
  (defn isPurchased [self lockableFeature]
    (return False))
  (defn onCreate [self anyType stateObject]
    None)
  (defn onDestroy [self]
    None)
  (defn onStart [self]
    None)
  (defn onActivityResult [self requestCode resultCode dataObject]
    None)
  (defn onSaveInstanceState [self anyType]
    None)
  (defn onStop [self]
    None)
  (defn requestPurchase [self lockableFeature]
    None)
  (defn requestReceipts [self]
    None)
  (defn add [self lockableFeature]
    None)
  (defn getUserName [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn isEnabled [self]
    (return False))
  (defn requestProducts [self]
    None))

; from org.allbinary.logic.string.StringUtil import StringUtil

