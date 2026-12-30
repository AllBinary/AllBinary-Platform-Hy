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
; Java interface
(defclass AbeClientInformationInterface []
  (defn init [self]
    (raise (NotImplementedError)))
  (defn getOperatingSystemInterface [self]
    (import org.allbinary.logic.system.os.GenericOperatingSystem [GenericOperatingSystem])
    (raise (NotImplementedError)))
  (defn getName [self]
    (raise (NotImplementedError)))
  (defn getSpecialName [self]
    (raise (NotImplementedError)))
  (defn getVersion [self]
    (raise (NotImplementedError)))
  (defn getLicenseId [self]
    (raise (NotImplementedError)))
  (defn getLicenseServers [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn getLicenseServer [self #^ int index]
    (raise (NotImplementedError)))
  (defn getNumberOfLicenseServers [self]
    (raise (NotImplementedError)))
  (defn toHashtable [self]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (raise (NotImplementedError)))
  (defn isSameId [self #^ str alicenseId]
    (raise (NotImplementedError)))
  (defn isLargerOrDifferentServerList [self #^ BasicArrayList vector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn isHardSale [self]
    (raise (NotImplementedError)))
  (defn toShortString [self]
    (raise (NotImplementedError))))

; from org.allbinary.logic.system.os.GenericOperatingSystem import GenericOperatingSystem
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList

