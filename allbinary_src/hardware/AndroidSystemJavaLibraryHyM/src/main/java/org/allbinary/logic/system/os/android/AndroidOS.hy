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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import org.allbinary.logic.system.os.GenericOperatingSystem [GenericOperatingSystem])
(defclass [java_inherited_overloads] AndroidOS [GenericOperatingSystem]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "stringBuffer" None))
    (. (vars self) (setdefault "DEVICE_ID" None))
    (. (vars self) (setdefault "DEVICE_SOFTWARE_VERSION" None))
    (. (vars self) (setdefault "LINE_1_NUMBER" None))
    (. (vars self) (setdefault "OUYA" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv self.stringBuffer (StringMaker))
    (setv self.DEVICE_ID "DeviceId")
    (setv self.DEVICE_SOFTWARE_VERSION "DeviceSoftwareVersion")
    (setv self.LINE_1_NUMBER "Line1Number")
    (setv self.OUYA "ouya")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.logic.system.os.android.AndroidSystemProperties [AndroidSystemProperties])
    (import org.allbinary.android.AndroidInfoFactory [AndroidInfoFactory])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv SDK_VERSION (. (AndroidInfoFactory.getInstance) (getVersion)))
    (when (> SDK_VERSION 10)
      (setv self.scalable True))
    (setv properties (AndroidSystemProperties.getInstance))
    (setv commonStrings (CommonSeps.getInstance))
    (self.stringBuffer.append self.DEVICE_ID)
    (self.stringBuffer.append commonStrings.EQUALS)
    (self.stringBuffer.append (properties.getDeviceId))
    (self.stringBuffer.append commonStrings.SPACE)
    (self.stringBuffer.append self.DEVICE_SOFTWARE_VERSION)
    (self.stringBuffer.append commonStrings.EQUALS)
    (self.stringBuffer.append (properties.getDeviceSoftwareVersion))
    (self.stringBuffer.append commonStrings.SPACE)
    (self.stringBuffer.append self.LINE_1_NUMBER)
    (self.stringBuffer.append commonStrings.EQUALS)
    (self.stringBuffer.append (properties.getLine1Number))
    (self.stringBuffer.append commonStrings.SPACE)
    (self.stringBuffer.append "NetworkCountryIso")
    (self.stringBuffer.append commonStrings.EQUALS)
    (self.stringBuffer.append (properties.getNetworkCountryIso))
    (self.stringBuffer.append commonStrings.SPACE)
    (self.stringBuffer.append "NetworkOperator")
    (self.stringBuffer.append commonStrings.EQUALS)
    (self.stringBuffer.append (properties.getNetworkOperator))
    (self.stringBuffer.append commonStrings.SPACE)
    (self.stringBuffer.append "NetworkOperatorName")
    (self.stringBuffer.append commonStrings.EQUALS)
    (self.stringBuffer.append (properties.getNetworkOperatorName))
    (self.stringBuffer.append commonStrings.SPACE)
    (self.stringBuffer.append "NetworkType")
    (self.stringBuffer.append commonStrings.EQUALS)
    (self.stringBuffer.appendint (int (properties.getNetworkType)))
    (self.stringBuffer.append commonStrings.SPACE)
    (self.stringBuffer.append "PhoneType")
    (self.stringBuffer.append commonStrings.EQUALS)
    (self.stringBuffer.appendint (int (properties.getPhoneType)))
    (self.stringBuffer.append commonStrings.SPACE)
    (self.stringBuffer.append "SimCountryIso")
    (self.stringBuffer.append commonStrings.EQUALS)
    (self.stringBuffer.append (properties.getSimCountryIso))
    (self.stringBuffer.append commonStrings.SPACE)
    (self.stringBuffer.append "SimOperator")
    (self.stringBuffer.append commonStrings.EQUALS)
    (self.stringBuffer.append (properties.getSimOperator))
    (self.stringBuffer.append commonStrings.SPACE)
    (self.stringBuffer.append "SimOperatorName")
    (self.stringBuffer.append commonStrings.EQUALS)
    (self.stringBuffer.append (properties.getSimOperatorName))
    (self.stringBuffer.append commonStrings.SPACE)
    (self.stringBuffer.append "SimSerialNumber")
    (self.stringBuffer.append commonStrings.EQUALS)
    (self.stringBuffer.append (properties.getSimSerialNumber))
    (self.stringBuffer.append commonStrings.SPACE)
    (self.stringBuffer.append "SubscriberId")
    (self.stringBuffer.append commonStrings.EQUALS)
    (self.stringBuffer.append (properties.getSubscriberId))
    (self.stringBuffer.append commonStrings.SPACE)
    (self.stringBuffer.append "VoiceMailAlphaTag")
    (self.stringBuffer.append commonStrings.EQUALS)
    (self.stringBuffer.append (properties.getVoiceMailAlphaTag))
    (self.stringBuffer.append commonStrings.SPACE)
    (self.stringBuffer.append "VoiceMailNumber")
    (self.stringBuffer.append commonStrings.EQUALS)
    (self.stringBuffer.append (properties.getVoiceMailNumber))
    (self.stringBuffer.append commonStrings.SPACE)
    None)
  (defn isOverScan [self]
    (import org.allbinary.logic.system.os.android.AndroidSystemProperties [AndroidSystemProperties])
    (setv properties (AndroidSystemProperties.getInstance))
    (when (>= (. (properties.getDevice) (lower) (find self.OUYA)) 0)
      (return True))
    (return False))
  (defn getOverScanXPercent [self]
    (return 90))
  (defn getOverScanYPercent [self]
    (return 90))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv osBuffer (StringMaker))
    (osBuffer.append (java_super_call (super) "toString"))
    (osBuffer.append (. (CommonSeps.getInstance) SPACE))
    (osBuffer.append "Other System Info: \n")
    (osBuffer.append (str self.stringBuffer))
    (return (str osBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.android.AndroidInfoFactory import AndroidInfoFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps

