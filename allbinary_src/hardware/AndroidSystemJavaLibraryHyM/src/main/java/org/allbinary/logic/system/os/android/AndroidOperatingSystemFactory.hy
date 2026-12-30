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
; package org.allbinary.logic.system.os.android
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AndroidOperatingSystemFactory []
  (setv #^ AndroidOperatingSystemFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.tsUtil (TsUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return AndroidOperatingSystemFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getOperatingSystemInstance [self]
    (import org.allbinary.logic.system.os.android.AndroidOS [AndroidOS])
    (import org.allbinary.logic.system.os.android.AndroidOS [AndroidOS])
    (import org.allbinary.logic.system.os.GenericOperatingSystem [GenericOperatingSystem])
    (import org.allbinary.logic.system.os.NoOperatingSystem [NoOperatingSystem])
    (import org.allbinary.logic.system.os.OperatingSystems [OperatingSystems])
    (import org.allbinary.logic.system.os.SystemProperties [SystemProperties])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv GenericOperatingSystem None)
      (setv systemProperties (SystemProperties.getInstance))
      (setv osName (systemProperties.getName))
      (if (= (- (> osName (. (OperatingSystems.getInstance) ANDROID)) (< osName (. (OperatingSystems.getInstance) ANDROID))) 0)
        (setv GenericOperatingSystem (AndroidOS))
        (if (java_predicate (OperatingSystems.getInstance) "isUnknownSpecificOSAllowed")
          (setv GenericOperatingSystem (AndroidOS))
          (raise (Exception (+ "Specific Android OS Not Supported: " (if (is-not osName None) osName "null"))))))
      (return GenericOperatingSystem)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put "Failed to get OperatingSystem returning NoOperatingSystem" self commonStrings.GET_INSTANCE e)
        (return NoOperatingSystem.NO_OPERATING_SYSTEM)))
    None))

; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.os.GenericOperatingSystem import GenericOperatingSystem
; from org.allbinary.logic.system.os.NoOperatingSystem import NoOperatingSystem
; from org.allbinary.logic.system.os.OperatingSystems import OperatingSystems
; from org.allbinary.logic.system.os.SystemProperties import SystemProperties
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _AndroidOperatingSystemFactory_instance []
  (return (AndroidOperatingSystemFactory)))

(lazy_static AndroidOperatingSystemFactory "instance" _AndroidOperatingSystemFactory_instance)

