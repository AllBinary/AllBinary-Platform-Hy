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
; package org.allbinary.logic.system.os.solaris
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass SolarisOperatingSystemFactory []
  (setv #^ SolarisOperatingSystemFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return SolarisOperatingSystemFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getOperatingSystemInstance [self]
    (import org.allbinary.logic.system.os.solaris.SolarisOS [SolarisOS])
    (import org.allbinary.logic.system.os.solaris.SolarisOS [SolarisOS])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.system.os.GenericOperatingSystem [GenericOperatingSystem])
    (import org.allbinary.logic.system.os.NoOperatingSystem [NoOperatingSystem])
    (import org.allbinary.logic.system.os.OperatingSystems [OperatingSystems])
    (import org.allbinary.logic.system.os.SystemProperties [SystemProperties])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv operatingSystems (OperatingSystems.getInstance))
      (setv osName (. (SystemProperties.getInstance) (getName)))
      (setv operatingSystemInterface None)
      (if (= (java_compare_to osName operatingSystems.SOLARIS) 0)
        (setv operatingSystemInterface (SolarisOS))
        (if (java_predicate operatingSystems "isUnknownSpecificOSAllowed")
          (setv operatingSystemInterface (SolarisOS))
          (raise (Exception (+ "Specific Solaris OS Not Supported: " (if (is-not osName None) osName "null"))))))
      (return operatingSystemInterface)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) FACTORYERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e))
        (return NoOperatingSystem.NO_OPERATING_SYSTEM)))
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from org.allbinary.logic.system.os.GenericOperatingSystem import GenericOperatingSystem
; from org.allbinary.logic.system.os.NoOperatingSystem import NoOperatingSystem
; from org.allbinary.logic.system.os.OperatingSystems import OperatingSystems
; from org.allbinary.logic.system.os.SystemProperties import SystemProperties
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _SolarisOperatingSystemFactory_instance []
  (return (SolarisOperatingSystemFactory)))

(lazy_static SolarisOperatingSystemFactory "instance" _SolarisOperatingSystemFactory_instance)

