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
; package org.allbinary.logic.system.security.licensing.client
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(defclass AbeLicenseClient []
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.MINSERVERS 3)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn get [self #^ AbeClientInformationInterface abeClientInformation]
    (import org.allbinary.logic.system.security.licensing.client.XmlRpcAbeLicenseRetrievalClient [XmlRpcAbeLicenseRetrievalClient])
    (import org.allbinary.business.init.LicenseInitInfo [LicenseInitInfo])
    (import org.allbinary.business.init.LicenseInitInfoUtil [LicenseInitInfoUtil])
    (import org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient [XmlRpcAbeClient])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.AbeLicenseInterface [AbeLicenseInterface])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (with [(java_monitor self.lockObject)]
      (try
        (self.logUtil.putF self.commonStrings.START self self.commonStrings.GET)
        (setv xmlRpcAbeLicenseClient (XmlRpcAbeLicenseRetrievalClient abeClientInformation))
        (setv abeLicenseInterface (xmlRpcAbeLicenseClient.get None))
        (setv licenseId (abeLicenseInterface.getLicenseId))
        (setv servers (abeLicenseInterface.getServers))
        (setv isNewLicenseId False)
        (setv isBetterServerList False)
        (setv stringValidationUtil (StringValidationUtil.getInstance))
        (when (and (stringValidationUtil.isEmpty (abeClientInformation.getLicenseId)) (not (abeClientInformation.isSameId licenseId)))
          (setv isNewLicenseId True))
        (when (and (>= (servers.size) self.MINSERVERS) (abeClientInformation.isLargerOrDifferentServerList servers))
          (setv isBetterServerList True))
        (when (or isBetterServerList isNewLicenseId)
          (setv initInfo (. (LicenseInitInfoUtil.getInstance) (read)))
          (initInfo.setLicenseId licenseId)
          (initInfo.setServerList servers)
          (. (LicenseInitInfoUtil.getInstance) (write initInfo))
          (abeClientInformation.init))
        (self.logUtil.putF self.commonStrings.END self self.commonStrings.GET)
        (return abeLicenseInterface)
        (except [e Exception]
          (raise e))))
    None))

; from org.allbinary.business.init.LicenseInitInfo import LicenseInitInfo
; from org.allbinary.business.init.LicenseInitInfoUtil import LicenseInitInfoUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient import XmlRpcAbeClient
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.AbeLicenseInterface import AbeLicenseInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.thread.SynchObject import SynchObject
; from org.allbinary.util.BasicArrayList import BasicArrayList

