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
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.system.security.licensing.AbeLicenseInterface [AbeLicenseInterface])
(defclass AbeNoLicense [AbeLicenseInterface]
  (setv #^ AbeNoLicense abeNoLicense None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.serverVector (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return AbeNoLicense.abeNoLicense))
  (defn hasKey [self]
    (return False))
  (defn getKey [self #^ str keyName]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn getLicenseId [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn getSpecial [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn getServers [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.serverVector))
  (defn isValid [self]
    (return False))
  (defn getLicenseType [self]
    (import org.allbinary.logic.system.security.licensing.LicenseTypeFactory [LicenseTypeFactory])
    (return (. (LicenseTypeFactory.getInstance) UNKNOWN))))

; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _AbeNoLicense_abeNoLicense []
  (return (AbeNoLicense)))

(lazy_static AbeNoLicense "abeNoLicense" _AbeNoLicense_abeNoLicense)

