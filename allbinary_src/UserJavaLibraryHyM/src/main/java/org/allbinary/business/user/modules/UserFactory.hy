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
; package org.allbinary.business.user.modules
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.business.user.UserFactoryInterface [UserFactoryInterface])
(defclass UserFactory [UserFactoryInterface]
  (defn __init__ [self]
    None)
  (defn getInstance [self #^ HashMap hashMap]
    (import org.allbinary.business.user.modules.User [User])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (return (User hashMap))))

; from java.util.HashMap import HashMap
; from org.allbinary.business.user.UserInterface import UserInterface

