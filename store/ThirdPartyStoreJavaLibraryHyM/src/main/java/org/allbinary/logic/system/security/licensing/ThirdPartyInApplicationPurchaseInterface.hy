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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; Java interface
(defclass ThirdPartyInApplicationPurchaseInterface []
  (defn isPurchased [self #^ LockableFeature lockableFeature]
    (raise (NotImplementedError)))
  (defn onCreate [self #^ object anyType #^ object stateObject]
    (raise (NotImplementedError)))
  (defn onDestroy [self]
    (raise (NotImplementedError)))
  (defn onStart [self]
    (raise (NotImplementedError)))
  (defn onActivityResult [self #^ int requestCode #^ int resultCode #^ object dataObject]
    (raise (NotImplementedError)))
  (defn onSaveInstanceState [self #^ object anyType]
    (raise (NotImplementedError)))
  (defn onStop [self]
    (raise (NotImplementedError)))
  (defn requestPurchase [self #^ LockableFeature lockableFeature]
    (raise (NotImplementedError)))
  (defn requestReceipts [self]
    (raise (NotImplementedError)))
  (defn add [self #^ LockableFeature lockableFeature]
    (raise (NotImplementedError)))
  (defn getUserName [self]
    (raise (NotImplementedError)))
  (defn isEnabled [self]
    (raise (NotImplementedError))))


