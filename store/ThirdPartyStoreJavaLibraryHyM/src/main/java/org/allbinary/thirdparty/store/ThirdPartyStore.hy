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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass ThirdPartyStore []
  (defn _init_fields [self]
    (when (not-in "authorized" (vars self))
      (setv self.authorized False))
    (when (not-in "name" (vars self))
      (setv self.name None))
    None)
  (defn __init__ [self #^ str name]
    (__class__._init_fields self)
    (setv self.name name)
    None)
  (defn authorize [self #^ AbeClientInformationInterface clientInformationInterface]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    None)
  (defn isAuthorized [self]
    (return self.authorized))
  (defn setAuthorized [self #^ bool authorized]
    (setv self.authorized authorized)
    None)
  (defn getName [self]
    (return self.name)))

; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface

