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
; package org.allbinary.logic.system.security
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AbKeys []
  (setv #^ AbKeys instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return AbKeys.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getKey [self #^ AbeClientInformationInterface abeClientInformation #^ str keyName]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory [AbeLicenseInterfaceFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (with [(java_monitor self.lockObject)]
      (try
        (self.logUtil.putF (+ "Getting Key: " (if (is-not keyName None) keyName "null")) self "getKey")
        (when (or (= (java_compare_to keyName "DirectX 8") 0) (= (java_compare_to keyName "DirectX") 0) (= (java_compare_to keyName "Low Level") 0) (= (java_compare_to keyName "System Drivers") 0))
          (return "Temp For Input Library"))
        (return (. (AbeLicenseInterfaceFactory.getInstance) (getLicenseInstance abeClientInformation) (getKey keyName)))
        (except [e LicensingException]
          (raise e))
        (except [e Exception]
          (self.logUtil.put "Licensing Failure" self "getKey()" e)
          (raise (LicensingException "Unknown License Failure")))))
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory import AbeLicenseInterfaceFactory
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.thread.SynchObject import SynchObject
(defn _AbKeys_instance []
  (return (AbKeys)))

(lazy_static AbKeys "instance" _AbKeys_instance)

