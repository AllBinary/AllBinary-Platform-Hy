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
; package org.allbinary.business.init
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LicenseInitInfoUtil []
  (setv #^ LicenseInitInfoUtil instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (setv self.INITFILENAME "licenseinitdata.dat")
    (setv self.ABOUT "about")
    (setv self.PRIVACY_POLICY "privacy_policy")
    (setv self.OFFICIAL_ALLBINARY_SERVICES_SERVER "https://services.allbinary.com/LicServ/serverssl.php")
    None)
  (defn [staticmethod] getInstance []
    (return LicenseInitInfoUtil.instance))
  (defn setFilePath [self #^ str filePath]
    (with [(java_monitor self.lockObject)]
      None)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn write [self #^ LicenseInitInfo initData]
    (with [(java_monitor self.lockObject)]
      None)
    None)
  (defn read [self]
    (with [(java_monitor self.lockObject)]
      (return (self.readAgain 0)))
    None)
  (defn readAgain [self #^ int initializeCounter]
    (import org.allbinary.business.init.LicenseInitInfo [LicenseInitInfo])
    (with [(java_monitor self.lockObject)]
      (setv licenseInitInfo (LicenseInitInfo))
      (licenseInitInfo.clearServers)
      (licenseInitInfo.addServer self.OFFICIAL_ALLBINARY_SERVICES_SERVER)
      (return licenseInitInfo))
    None))

; from org.allbinary.thread.SynchObject import SynchObject
(defn _LicenseInitInfoUtil_instance []
  (return (LicenseInitInfoUtil)))

(lazy_static LicenseInitInfoUtil "instance" _LicenseInitInfoUtil_instance)

