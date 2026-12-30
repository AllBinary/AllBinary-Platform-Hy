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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
; This is the information sent to the license server
(defclass ClientInformation [AbeClientInformationInterface]
  (defn _init_fields [self]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.system.os.NoOperatingSystem [NoOperatingSystem])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv self.operatingSystemInterface NoOperatingSystem.NO_OPERATING_SYSTEM)
    (setv self.tsUtil (TsUtil.getInstance))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "shortName" (vars self))
      (setv self.shortName None))
    (when (not-in "version" (vars self))
      (setv self.version None))
    (when (not-in "specialName" (vars self))
      (setv self.specialName None))
    (setv self.hardSale True)
    (setv self.licenseId (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.licenseServers (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))
    None)
  (defn __init__ [self #^ str name #^ str version #^ str specialName #^ str shortName]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (__class__._init_fields self)
    (setv self.name name)
    (setv self.version version)
    (setv self.specialName specialName)
    (setv self.shortName (str (. (StringMaker) (append shortName) (append (. (CommonSeps.getInstance) UNDERSCORE)) (append version))))
    (self.init)
    None)
  (defn init [self]
    None)
  (defn getOperatingSystemInterface [self]
    (import org.allbinary.logic.system.os.GenericOperatingSystem [GenericOperatingSystem])
    (return self.operatingSystemInterface))
  (defn getName [self]
    (return self.name))
  (defn getSpecialName [self]
    (return self.specialName))
  (defn getVersion [self]
    (return self.version))
  (defn getLicenseId [self]
    (return self.licenseId))
  (defn getLicenseServers [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.licenseServers))
  (defn getLicenseServer [self #^ int index]
    (return (get self.licenseServers.objectArray index)))
  (defn getNumberOfLicenseServers [self]
    (return (self.licenseServers.size)))
  (defn toHashtable [self]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationData [AbeClientInformationData])
    (import org.allbinary.logic.system.hardware.HardwareInterface [HardwareInterface])
    (import org.allbinary.logic.system.hardware.SystemHardwareFactory [SystemHardwareFactory])
    (import org.allbinary.logic.system.os.GenericOperatingSystem [GenericOperatingSystem])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv abeClientInformationData (AbeClientInformationData.getInstance))
    (setv genericOperatingSystem (self.getOperatingSystemInterface))
    (setv clientInfoHashtable (. (StdUtil.getInstance) (createHashtable)))
    (clientInfoHashtable.put abeClientInformationData.NAME self.name)
    (clientInfoHashtable.put abeClientInformationData.VERSION self.version)
    (clientInfoHashtable.put abeClientInformationData.SPECIALNAME self.specialName)
    (clientInfoHashtable.put abeClientInformationData.LICENSEID (self.getLicenseId))
    (clientInfoHashtable.put abeClientInformationData.OSNAME (genericOperatingSystem.getName))
    (clientInfoHashtable.put abeClientInformationData.OSARCH (genericOperatingSystem.getArch))
    (clientInfoHashtable.put abeClientInformationData.OSVERSION (genericOperatingSystem.getVersion))
    (clientInfoHashtable.put abeClientInformationData.OS (str genericOperatingSystem))
    (setv hardwareInterface (. (SystemHardwareFactory.getInstance) (getInstance genericOperatingSystem)))
    (setv hardwareString (str hardwareInterface))
    (clientInfoHashtable.put abeClientInformationData.HARDWARE hardwareString)
    (return clientInfoHashtable))
  (defn isSameId [self #^ str alicenseId]
    (if (= (- (> (self.getLicenseId) alicenseId) (< (self.getLicenseId) alicenseId)) 0)
      (return True)
      (return False))
    None)
  (defn isLargerOrDifferentServerList [self #^ BasicArrayList list_]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv size (if (and (<= (setx _jw (- (list_.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv currentSize (if (and (<= (setx _jw (- (self.licenseServers.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (when (> size currentSize)
      (return True))
    (for [index (range size (- 0 1) (- 1))]
      (setv newServerName (get list_.objectArray index))
      (for [index2 (range currentSize (- 0 1) (- 1))]
        (setv nextOldServerName (get self.licenseServers.objectArray index))
        (when (!= (- (> newServerName nextOldServerName) (< newServerName nextOldServerName)) 0)
          (return True))))
    (return False))
  (defn setHardSale [self #^ bool hardSale]
    (setv self.hardSale hardSale)
    None)
  (defn isHardSale [self]
    (return self.hardSale))
  (defn setOperatingSystemInterface [self #^ GenericOperatingSystem operatingSystemInterface]
    (import org.allbinary.logic.system.os.GenericOperatingSystem [GenericOperatingSystem])
    (setv self.operatingSystemInterface operatingSystemInterface)
    None)
  (defn setLicenseId [self #^ str licenseId]
    (setv self.licenseId licenseId)
    None)
  (defn setLicenseServers [self #^ BasicArrayList licenseServers]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv self.licenseServers licenseServers)
    None)
  (defn toShortString [self]
    (return self.shortName)))

; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.hardware.HardwareInterface import HardwareInterface
; from org.allbinary.logic.system.hardware.SystemHardwareFactory import SystemHardwareFactory
; from org.allbinary.logic.system.os.GenericOperatingSystem import GenericOperatingSystem
; from org.allbinary.logic.system.os.NoOperatingSystem import NoOperatingSystem
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.util.ABHashtable import ABHashtable

