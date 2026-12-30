; 
; AllBinary Open License Version 1 
; Copyright (c) 2026 AllBinary 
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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicUserRoles []
  (setv #^ BasicUserRoles instance None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.roleVector (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return BasicUserRoles.instance))
  (defn getRole [self #^ str role]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv roleVector (self.getAll))
    (setv size (roleVector.size))
    (for [index (range 0 size)]
      (setv userRole (roleVector.get index))
      (when (= (java_compare_to role (str userRole)) 0)
        (return userRole)))
    (raise (Exception "Unable to get role - Unknown Role")))
  (defn getAll [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.roleVector)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _BasicUserRoles_instance []
  (return (BasicUserRoles)))

(lazy_static BasicUserRoles "instance" _BasicUserRoles_instance)

