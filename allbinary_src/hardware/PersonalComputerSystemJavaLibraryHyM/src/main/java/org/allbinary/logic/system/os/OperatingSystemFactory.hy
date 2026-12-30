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
; package org.allbinary.logic.system.os
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OperatingSystemFactory []
  (setv #^ OperatingSystemFactory instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.lockObject (object))
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.genericOperatingSystem NoOperatingSystem.NO_OPERATING_SYSTEM)
    (setv self.hasDetected False)
    None)
  (defn [staticmethod] getInstance []
    (return OperatingSystemFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getOperatingSystemInstance [self]
    (import org.allbinary.logic.system.os.OperatingSystems [OperatingSystems])
    (import org.allbinary.logic.system.os.SystemProperties [SystemProperties])
    (import org.allbinary.logic.system.os.NoOperatingSystem [NoOperatingSystem])
    (import org.allbinary.logic.communication.log.Log [Log])
    (import org.allbinary.logic.communication.log.LogFactory [LogFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.system.os.linux.LinuxOperatingSystemFactory [LinuxOperatingSystemFactory])
    (import org.allbinary.logic.system.os.solaris.SolarisOperatingSystemFactory [SolarisOperatingSystemFactory])
    (import org.allbinary.logic.system.os.windows.WindowsOperatingSystemFactory [WindowsOperatingSystemFactory])
    (with [(java_monitor self.lockObject)]
      (try
        (setv operatingSystems (OperatingSystems.getInstance))
        (setv systemProperties (SystemProperties.getInstance))
        (setv osName (systemProperties.getName))
        (setv osArch (systemProperties.getArch))
        (setv osVersion (systemProperties.getVersion))
        (when (not self.hasDetected)
          (self.logUtil.putF (+ "osName: " (if (is-not osName None) osName "null")) self self.commonStrings.GET_INSTANCE)
          (setv self.hasDetected True)
          (cond
            (>= (osName.find operatingSystems.LINUX) 0)
              (do
                (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) FACTORYERROR))
                  (self.logUtil.putF "Found a Linux OS" self self.commonStrings.GET_INSTANCE))
                (setv self.genericOperatingSystem (. (LinuxOperatingSystemFactory.getInstance) (getOperatingSystemInstance))))
            (>= (osName.find operatingSystems.WINDOWS) 0)
              (do
                (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) FACTORYERROR))
                  (self.logUtil.putF "Found a Windows OS" self self.commonStrings.GET_INSTANCE))
                (setv self.genericOperatingSystem (. (WindowsOperatingSystemFactory.getInstance) (getOperatingSystemInstance))))
            (>= (osName.find operatingSystems.SOLARIS) 0)
              (do
                (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) FACTORYERROR))
                  (self.logUtil.putF "Found a Solaris OS" self self.commonStrings.GET_INSTANCE))
                (setv self.genericOperatingSystem (. (SolarisOperatingSystemFactory.getInstance) (getOperatingSystemInstance))))
            True
              (raise (Exception (str (. (StringMaker) (append "OS Not Supported: ") (append osName))))))
          (setv log (LogFactory.getInstanceF (str (. (StringMaker) (append "OperatingSystem Info: ") (append (. (StringUtil.getInstance) (toString self.genericOperatingSystem))))) self self.commonStrings.GET_INSTANCE))
          (print (if (is-not (setx _js (str log)) None) _js "null"))
          (self.logUtil.putL log))
        (return self.genericOperatingSystem)
        (except [e Exception]
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) FACTORYERROR))
            (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.GET_INSTANCE e))
          (return NoOperatingSystem.NO_OPERATING_SYSTEM))))
    None))

; from org.allbinary.logic.communication.log.Log import Log
; from org.allbinary.logic.communication.log.LogFactory import LogFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.os.linux.LinuxOperatingSystemFactory import LinuxOperatingSystemFactory
; from org.allbinary.logic.system.os.solaris.SolarisOperatingSystemFactory import SolarisOperatingSystemFactory
; from org.allbinary.logic.system.os.windows.WindowsOperatingSystemFactory import WindowsOperatingSystemFactory
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.logic.system.os.NoOperatingSystem [NoOperatingSystem])
(defn _OperatingSystemFactory_instance []
  (return (OperatingSystemFactory)))

(lazy_static OperatingSystemFactory "instance" _OperatingSystemFactory_instance)

