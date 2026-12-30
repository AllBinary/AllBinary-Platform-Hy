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
; package org.allbinary.logic.communication.ftp.configuration
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.communication.ftp.configuration.FtpConfigurationInterface [FtpConfigurationInterface])
(defclass FtpConfiguration [FtpConfigurationInterface]
  (defn _init_fields [self]
    (when (not-in "ftpServer" (vars self))
      (setv self.ftpServer None))
    (when (not-in "ftpPath" (vars self))
      (setv self.ftpPath None))
    (when (not-in "ftpUserName" (vars self))
      (setv self.ftpUserName None))
    (when (not-in "ftpPassword" (vars self))
      (setv self.ftpPassword None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor0 [self]
    (__class__._init_fields self)
    None)
  (defn _constructor1 [self #^ HashMap hashMap]
    (import org.allbinary.logic.communication.ftp.configuration.FtpConfigurationData [FtpConfigurationData])
    (import org.allbinary.logic.communication.ftp.configuration.FtpConfigurationData [FtpConfigurationData])
    (import org.allbinary.logic.communication.ftp.configuration.FtpConfigurationData [FtpConfigurationData])
    (import org.allbinary.logic.communication.ftp.configuration.FtpConfigurationData [FtpConfigurationData])
    (import java.util.HashMap [HashMap])
    (__class__._init_fields self)
    (setv self.ftpServer (hashMap.get FtpConfigurationData.SERVER))
    (setv self.ftpPath (hashMap.get FtpConfigurationData.PATH))
    (setv self.ftpUserName (hashMap.get FtpConfigurationData.USERNAME))
    (setv self.ftpPassword (hashMap.get FtpConfigurationData.PASSWORD))
    None)
  (defn getServer [self]
    (return self.ftpServer))
  (defn getPath [self]
    (return self.ftpPath))
  (defn getUserName [self]
    (return self.ftpUserName))
  (defn getPassword [self]
    (return self.ftpPassword))
  (defn setServer [self #^ str value]
    (setv self.ftpServer value)
    None)
  (defn setPath [self #^ str value]
    (setv self.ftpPath value)
    None)
  (defn setUserName [self #^ str value]
    (setv self.ftpUserName value)
    None)
  (defn setPassword [self #^ str value]
    (setv self.ftpPassword value)
    None))

; from java.util.HashMap import HashMap

