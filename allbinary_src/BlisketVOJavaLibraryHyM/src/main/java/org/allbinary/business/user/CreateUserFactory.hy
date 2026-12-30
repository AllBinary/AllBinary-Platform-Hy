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
; package org.allbinary.business.user
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass CreateUserFactory []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance [#^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.role.UserRole [UserRole])
    (import org.allbinary.business.user.role.UserRoleB [UserRoleB])
    (import org.allbinary.business.user.role.UserRoleData [UserRoleData])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (if (is-not hashMap None)
      (do
        (setv roleString (hashMap.get UserRoleData.NAME))
        (if (not (. (StringValidationUtil.getInstance) (isEmpty roleString)))
          (do
            (setv role (UserRoleB.getRole roleString))
            (return (. (role.getUserFactory) (getInstance hashMap))))
          (raise (Exception "No Role Specified"))))
      (raise (Exception "Null HashMap")))
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.business.user.role.UserRole import UserRole
; from org.allbinary.business.user.role.UserRoleB import UserRoleB
; from org.allbinary.business.user.role.UserRoleData import UserRoleData
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil

