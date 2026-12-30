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
; package org.allbinary.logic.system.loader
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.system.loader.NativeLibraryHelperWrapper [NativeLibraryHelperWrapper])
(defclass [java_inherited_overloads] SecuredNativeLibraryHelperWrapper [NativeLibraryHelperWrapper]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "securedNativeLibraryInterface" None))
    None)
  (defn _init_fields [self]
    (when (not-in "securedNativeLibraryInterface" (vars self))
      (setv self.securedNativeLibraryInterface None))
    None)
  (defn __init__ [self #^ SecuredNativeLibraryInterface securedNativeLibraryInterface]
    (__class__._java_defaults self)
    (. (super) (__init__ (securedNativeLibraryInterface.getLibraryName)))
    (__class__._init_fields self)
    (setv self.securedNativeLibraryInterface securedNativeLibraryInterface)
    None)
  (defn unlock [self #^ AbeClientInformationInterface abeClientInformation]
    (import org.allbinary.logic.system.security.AbKeys [AbKeys])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (return (self.securedNativeLibraryInterface.unlock (. (AbKeys.getInstance) (getKey abeClientInformation (self.securedNativeLibraryInterface.getName)))))))

; from org.allbinary.logic.system.security.AbKeys import AbKeys
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException

