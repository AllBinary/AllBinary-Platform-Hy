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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.system.security.licensing.ClientInformation [ClientInformation])
; This is the information sent to the license server
(defclass [java_inherited_overloads] AbeClientInformation [ClientInformation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self #^ str name #^ str version #^ str specialName #^ str shortName]
    (__class__._java_defaults self)
    (. (super) (__init__ name version specialName shortName))
    (__class__._init_fields self)
    None)
  (defn init [self]
    (import org.allbinary.business.init.LicenseInitInfo [LicenseInitInfo])
    (import org.allbinary.business.init.LicenseInitInfoUtil [LicenseInitInfoUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.system.os.OperatingSystemFactory [OperatingSystemFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (self.setOperatingSystemInterface (. (OperatingSystemFactory.getInstance) (getOperatingSystemInstance)))
      (setv licenseInitInfo (. (LicenseInitInfoUtil.getInstance) (read)))
      (self.setLicenseId (licenseInitInfo.getLicenseId))
      (self.setLicenseServers (licenseInitInfo.getServerList))
      (setv stringValidationUtil (StringValidationUtil.getInstance))
      (when (stringValidationUtil.isEmpty (self.getLicenseId))
        (setv NONE "No License Id")
        (self.setLicenseId NONE))
      (setv commonStrings (CommonStrings.getInstance))
      (PreLogUtil.put (str (. (StringMaker) (append "Special Name: ") (append (self.getSpecialName)))) self commonStrings.CONSTRUCTOR)
      (except [e Exception]
        (setv logUtil (LogUtil.getInstance))
        (setv commonStrings (CommonStrings.getInstance))
        (logUtil.put commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR e)))
    None))

; from org.allbinary.business.init.LicenseInitInfo import LicenseInitInfo
; from org.allbinary.business.init.LicenseInitInfoUtil import LicenseInitInfoUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.system.os.OperatingSystemFactory import OperatingSystemFactory
; from org.allbinary.string.CommonStrings import CommonStrings

