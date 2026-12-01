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
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LicenseInitInfoUtil []
  (setv #^ LicenseInitInfoUtil instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (setv self.INITFILENAME "licenseinitdata.dat")
    (setv self.ABOUT "about")
    (setv self.PRIVACY_POLICY "privacy_policy")
    (setv self.OFFICIAL_ALLBINARY_SERVICES_SERVER "https://services.allbinary.com/LicServ/serverssl.php")
    None)
  (defn [staticmethod] getInstance []
    (return LicenseInitInfoUtil.instance))
  (defn setFilePath [self filePath]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_setFilePath_unlocked") (__get__ self __class__)) filePath)))
    None)
  (defn _setFilePath_unlocked [self filePath]
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn write [self initData]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_write_unlocked") (__get__ self __class__)) initData)))
    None)
  (defn _write_unlocked [self initData]
    None)
  (defn read [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_read_unlocked") (__get__ self __class__)))))
    None)
  (defn _read_unlocked [self]
    (return (self.readAgain 0)))
  (defn readAgain [self initializeCounter]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_readAgain_unlocked") (__get__ self __class__)) initializeCounter)))
    None)
  (defn _readAgain_unlocked [self initializeCounter]
    (import org.allbinary.business.init.LicenseInitInfo [LicenseInitInfo])
    (setv licenseInitInfo (LicenseInitInfo))
    (licenseInitInfo.clearServers)
    (licenseInitInfo.addServer self.OFFICIAL_ALLBINARY_SERVICES_SERVER)
    (return licenseInitInfo)))

(defn _LicenseInitInfoUtil_instance []
  (return (LicenseInitInfoUtil)))

(lazy_static LicenseInitInfoUtil "instance" _LicenseInitInfoUtil_instance)

