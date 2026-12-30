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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.business.user.role.UserRole [UserRole])
(defclass [java_inherited_overloads] UserRoleB [UserRole]
  (setv #^ SynchObject CLASS_LOCK_OBJECT None)
  (setv #^ BasicArrayList roleVector None)
  (setv _lock (threading.RLock))
  (defn __init__ [self #^ BasicUserRole aBasicUserRole #^ UserFactoryInterface aUserFactoryInterface]
    (import org.allbinary.business.user.UserFactoryInterface [UserFactoryInterface])
    (. (super) (__init__ aBasicUserRole aUserFactoryInterface))
    (UserRoleB.roleVector.add self)
    None)
  (defn [staticmethod] getRole [#^ str role]
    (import org.allbinary.business.user.role.UserRoleFactory [UserRoleFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (with [(java_monitor UserRoleB.CLASS_LOCK_OBJECT)]
      (UserRoleFactory.getInstance)
      (when (not (. (StringValidationUtil.getInstance) (isEmpty role)))
        (setv roleVector (UserRoleB.getAll))
        (setv size (roleVector.size))
        (for [index (range 0 size)]
          (setv userRole (roleVector.get index))
          (when (= (java_compare_to role (str userRole)) 0)
            (return userRole))))
      (raise (Exception (+ "Unable to get role - Unknown Role = " (if (is-not role None) role "null")))))
    None)
  (defn [staticmethod] getAll []
    (import org.allbinary.business.user.role.UserRoleFactory [UserRoleFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (UserRoleFactory.getInstance)
    (return UserRoleB.roleVector)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.user.UserFactoryInterface import UserFactoryInterface
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.thread.SynchObject import SynchObject
(defn _UserRoleB_CLASS_LOCK_OBJECT []
  (import org.allbinary.thread.SynchObject [SynchObject])
  (return (SynchObject)))

(lazy_static UserRoleB "CLASS_LOCK_OBJECT" _UserRoleB_CLASS_LOCK_OBJECT)
(defn _UserRoleB_roleVector []
  (import org.allbinary.util.BasicArrayList [BasicArrayList])
  (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
  (return (BasicArrayListD)))

(lazy_static UserRoleB "roleVector" _UserRoleB_roleVector)

