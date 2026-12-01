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
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AbKeys []
  (setv #^ AbKeys instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return AbKeys.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getKey [self abeClientInformation keyName]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_getKey_unlocked") (__get__ self __class__)) abeClientInformation keyName)))
    None)
  (defn _getKey_unlocked [self abeClientInformation keyName]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory [AbeLicenseInterfaceFactory])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (try
      (self.logUtil.putF (+ "Getting Key: " keyName) self "getKey")
      (when (or (= (- (> keyName "DirectX 8") (< keyName "DirectX 8")) 0) (= (- (> keyName "DirectX") (< keyName "DirectX")) 0) (= (- (> keyName "Low Level") (< keyName "Low Level")) 0) (= (- (> keyName "System Drivers") (< keyName "System Drivers")) 0))
        (return "Temp For Input Library"))
      (return (. (AbeLicenseInterfaceFactory.getInstance) (getLicenseInstance abeClientInformation) (getKey keyName)))
      (except [e LicensingException]
        (raise e))
      (except [e Exception]
        (self.logUtil.put "Licensing Failure" self "getKey()" e)
        (raise (LicensingException "Unknown License Failure"))))
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory import AbeLicenseInterfaceFactory
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
(defn _AbKeys_instance []
  (return (AbKeys)))

(lazy_static AbKeys "instance" _AbKeys_instance)

