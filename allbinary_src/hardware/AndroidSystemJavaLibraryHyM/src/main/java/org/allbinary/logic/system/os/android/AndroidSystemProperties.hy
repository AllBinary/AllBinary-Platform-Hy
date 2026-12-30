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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AndroidSystemProperties []
  (setv #^ AndroidSystemProperties SINGLETON None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return AndroidSystemProperties.SINGLETON))
  (defn __init__ [self #^ Context context]
    (import android.content.Context [Context])
    (__class__._init_fields self)
    None)
  (defn getDeviceId [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn getDeviceSoftwareVersion [self]
    (return self.commonStrings.DISABLE))
  (defn getLine1Number [self]
    (return self.commonStrings.DISABLE))
  (defn getNetworkCountryIso [self]
    (return self.commonStrings.DISABLE))
  (defn getNetworkOperator [self]
    (return self.commonStrings.DISABLE))
  (defn getNetworkOperatorName [self]
    (return self.commonStrings.DISABLE))
  (defn getSimCountryIso [self]
    (return self.commonStrings.DISABLE))
  (defn getSimOperator [self]
    (return self.commonStrings.DISABLE))
  (defn getSimOperatorName [self]
    (return self.commonStrings.DISABLE))
  (defn getSimSerialNumber [self]
    (return self.commonStrings.DISABLE))
  (defn getSubscriberId [self]
    (return self.commonStrings.DISABLE))
  (defn getVoiceMailAlphaTag [self]
    (return self.commonStrings.DISABLE))
  (defn getVoiceMailNumber [self]
    (return self.commonStrings.DISABLE))
  (defn getNetworkType [self]
    (return (- 1)))
  (defn getPhoneType [self]
    (return (- 1)))
  (defn getBoard [self]
    (import android.os.Build [Build])
    (return Build.BOARD))
  (defn getBrand [self]
    (import android.os.Build [Build])
    (return Build.BRAND))
  (defn getDevice [self]
    (import android.os.Build [Build])
    (return Build.DEVICE))
  (defn getFingerprint [self]
    (import android.os.Build [Build])
    (return Build.FINGERPRINT))
  (defn getHost [self]
    (import android.os.Build [Build])
    (return Build.HOST))
  (defn getId [self]
    (import android.os.Build [Build])
    (return Build.ID))
  (defn getModel [self]
    (import android.os.Build [Build])
    (return Build.MODEL))
  (defn getProduct [self]
    (import android.os.Build [Build])
    (return Build.PRODUCT))
  (defn getTags [self]
    (import android.os.Build [Build])
    (return Build.TAGS))
  (defn getTime [self]
    (import android.os.Build [Build])
    (return Build.TIME))
  (defn getType [self]
    (import android.os.Build [Build])
    (return Build.TYPE))
  (defn getUser [self]
    (import android.os.Build [Build])
    (return Build.USER)))

; from android.content.Context import Context
; from android.os.Build import Build
; from org.allbinary.data.resource.ResourceUtil import ResourceUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _AndroidSystemProperties_SINGLETON []
  (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
  (return (AndroidSystemProperties (. (ResourceUtil.getInstance) (getContext)))))

(lazy_static AndroidSystemProperties "SINGLETON" _AndroidSystemProperties_SINGLETON)

