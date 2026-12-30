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
; package org.allbinary.thirdparty.store
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.thirdparty.store.ThirdPartyStore [ThirdPartyStore])
(defclass [java_inherited_overloads] NoThirdPartyStore [ThirdPartyStore]
  (defn __init__ [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (. (super) (__init__ (. (StringUtil.getInstance) EMPTY_STRING)))
    None)
  (defn authorize [self #^ AbeClientInformationInterface clientInformationInterface]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (self.setAuthorized True)
    None))

; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface

