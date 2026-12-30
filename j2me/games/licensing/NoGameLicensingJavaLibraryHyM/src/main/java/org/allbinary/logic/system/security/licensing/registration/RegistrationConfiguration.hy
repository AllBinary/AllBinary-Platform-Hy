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
; package org.allbinary.logic.system.security.licensing.registration
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass RegistrationConfiguration []
  (setv #^ RegistrationConfiguration SINGLETON None)
  (defn _init_fields [self]
    (setv self.registrationCode "No Registration Code")
    (setv self.NAME "registrationid")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return RegistrationConfiguration.SINGLETON))
  (defn read [self]
    None)
  (defn write [self]
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (return (str (. (StringMaker) (append "Registration Code: ") (append (self.getRegistrationCode))))))
  (defn __str__ [self]
    (return (self.toString)))
  (defn setRegistrationCode [self #^ str registrationCode]
    (setv self.registrationCode registrationCode)
    None)
  (defn getRegistrationCode [self]
    (return self.registrationCode)))

; from org.allbinary.logic.string.StringMaker import StringMaker
(defn _RegistrationConfiguration_SINGLETON []
  (return (RegistrationConfiguration)))

(lazy_static RegistrationConfiguration "SINGLETON" _RegistrationConfiguration_SINGLETON)

