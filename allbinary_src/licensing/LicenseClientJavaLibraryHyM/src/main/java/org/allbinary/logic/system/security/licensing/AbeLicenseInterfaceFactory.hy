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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import datetime)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AbeLicenseInterfaceFactory []
  (setv #^ AbeLicenseInterfaceFactory SINGLETON None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.time 0)
    (setv self.check False)
    (setv self.checkPeriod 36000000)
    (setv self.abeLicenseInterface None)
    None)
  (defn [staticmethod] getInstance []
    (return AbeLicenseInterfaceFactory.SINGLETON))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getLicenseInstance [self abeClientInformation]
    (if (self.isTimeToGetKey)
      (return (self.get abeClientInformation))
      (return self.abeLicenseInterface))
    None)
  (defn get [self abeClientInformation]
    (import org.allbinary.logic.system.security.licensing.AbeNoLicense [AbeNoLicense])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationData [AbeClientInformationData])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.system.security.licensing.client.AbeLicenseClient [AbeLicenseClient])
    (try
      (self.logUtil.putF "Getting Keys" self self.commonStrings.GET)
      (setv self.abeLicenseInterface (AbeNoLicense.getInstance))
      (setv licenseClient (AbeLicenseClient))
      (setv self.abeLicenseInterface (licenseClient.get abeClientInformation))
      (when (is-not self.abeLicenseInterface None)
        (self.logUtil.putF (+ "Default Key: " (str (self.abeLicenseInterface.getKey (. (AbeClientInformationData.getInstance) KEY)))) self self.commonStrings.GET))
      (return self.abeLicenseInterface)
      (except [e OSError]
        (self.logUtil.put "Licensing IO Error" self self.commonStrings.GET e)
        (raise (LicensingException "License Server Connection Error")))
      (except [e Exception]
        (self.logUtil.put "Licensing Failure" self self.commonStrings.GET e)
        (raise (LicensingException (+ "Unknown License Failure: " (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self))))))))
    None)
  (defn isTimeToGetKey [self]
    (import org.allbinary.logic.system.security.licensing.AbeNoLicense [AbeNoLicense])
    (setv calendar (datetime.datetime.now))
    (setv currentTime (calendar.getTimeInMillis))
    (if (or (is self.abeLicenseInterface None) (= self.abeLicenseInterface (AbeNoLicense.getInstance)) (not (java_predicate self.abeLicenseInterface "hasKey")) (self.isCheck) (> (- currentTime self.checkPeriod) self.time))
      (do
        (setv self.abeLicenseInterface None)
        (setv self.time currentTime)
        (return True))
      (return False))
    None)
  (defn setCheck [self check]
    (setv self.check check)
    None)
  (defn isCheck [self]
    (return self.check)))

; from java.io.IOException import IOException
; from java.util.Calendar import Calendar
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.security.licensing.client.AbeLicenseClient import AbeLicenseClient
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _AbeLicenseInterfaceFactory_SINGLETON []
  (return (AbeLicenseInterfaceFactory)))

(lazy_static AbeLicenseInterfaceFactory "SINGLETON" _AbeLicenseInterfaceFactory_SINGLETON)

