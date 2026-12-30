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
; package org.allbinary.business.user.role
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
; from java.io.Serializable import Serializable
(defclass UserRole [object]
  (defn _init_fields [self]
    (when (not-in "basicUserRole" (vars self))
      (setv self.basicUserRole None))
    (when (not-in "userFactoryInterface" (vars self))
      (setv self.userFactoryInterface None))
    None)
  (defn __init__ [self #^ BasicUserRole aBasicUserRole #^ UserFactoryInterface aUserFactoryInterface]
    (import org.allbinary.business.user.UserFactoryInterface [UserFactoryInterface])
    (__class__._init_fields self)
    (setv self.basicUserRole aBasicUserRole)
    (setv self.userFactoryInterface aUserFactoryInterface)
    None)
  (defn toString [self]
    (return (str self.basicUserRole)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn getBasicUserRole [self]
    (return self.basicUserRole))
  (defn getUserFactory [self]
    (import org.allbinary.business.user.UserFactoryInterface [UserFactoryInterface])
    (return self.userFactoryInterface))
  (defn getSessionTimeout [self]
    (return (self.basicUserRole.getSessionTimeout)))
  (defn getSessionInactivityTimeout [self]
    (return (self.basicUserRole.getSessionInactivityTimeout))))

; from org.allbinary.business.user.UserFactoryInterface import UserFactoryInterface

