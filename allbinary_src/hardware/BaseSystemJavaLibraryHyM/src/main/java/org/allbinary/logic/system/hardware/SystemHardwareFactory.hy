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
; package org.allbinary.logic.system.hardware
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass SystemHardwareFactory []
  (setv #^ SystemHardwareFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.hardwareInterface (NoHardware.getInstance))
    None)
  (defn [staticmethod] getInstance_j0 []
    (return SystemHardwareFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance_j1 [self #^ GenericOperatingSystem operatingSystemInterface]
    (import org.allbinary.logic.system.hardware.NoHardware [NoHardware])
    (import org.allbinary.logic.system.hardware.HardwareFactory [HardwareFactory])
    (import org.allbinary.logic.system.os.GenericOperatingSystem [GenericOperatingSystem])
    (try
      (when (is self.hardwareInterface (NoHardware.getInstance))
        (setv self.hardwareInterface (. (HardwareFactory.getInstance) (getInstance operatingSystemInterface))))
      (self.logUtil.putF "Found Hardware" self self.commonStrings.CONSTRUCTOR)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e)))
    (return self.hardwareInterface))
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args))))
  (defn [staticmethod] static_toString []
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv systemHardwareFactory (SystemHardwareFactory.getInstance_j0))
    (setv osBuffer (StringMaker))
    (osBuffer.append "Hardware Info: \n")
    (if (is-not systemHardwareFactory.hardwareInterface None)
      (osBuffer.append (str systemHardwareFactory.hardwareInterface))
      (osBuffer.append (. (StringUtil.getInstance) NULL_STRING)))
    (return (str osBuffer))))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.os.GenericOperatingSystem import GenericOperatingSystem
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.logic.system.hardware.NoHardware [NoHardware])
(defn _SystemHardwareFactory_instance []
  (return (SystemHardwareFactory)))

(lazy_static SystemHardwareFactory "instance" _SystemHardwareFactory_instance)

