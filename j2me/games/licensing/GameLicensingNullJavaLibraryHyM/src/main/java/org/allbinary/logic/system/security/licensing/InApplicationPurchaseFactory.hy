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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass InApplicationPurchaseFactory []
  (setv #^ InApplicationPurchaseFactory instance None)
  (defn [staticmethod] getInstance []
    (return InApplicationPurchaseFactory.instance))
  (defn __init__ [self]
    None)
  (defn init [self #^ object anyType #^ object stateObject]
    None)
  (defn onCreate [self #^ object anyType #^ object stateObject]
    None)
  (defn onStart [self]
    None)
  (defn onResult [self #^ int requestCode #^ int resultCode #^ object data]
    None)
  (defn onSaveState [self #^ object anyType]
    None)
  (defn onStop [self]
    None)
  (defn onDestroy [self]
    None)
  (defn purchase [self #^ LockableFeature lockableFeature]
    None)
  (defn isPurchased [self #^ LockableFeature lockableFeature]
    (return False))
  (defn add [self #^ LockableFeature lockableFeature]
    None)
  (defn getUserName [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn isEnabled [self]
    (return False)))

; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _InApplicationPurchaseFactory_instance []
  (return (InApplicationPurchaseFactory)))

(lazy_static InApplicationPurchaseFactory "instance" _InApplicationPurchaseFactory_instance)

