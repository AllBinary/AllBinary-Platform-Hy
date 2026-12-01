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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.business.user.role.UserRole [UserRole])
(defclass [java_inherited_overloads] UserRoleB [UserRole]
  (setv #^ BasicArrayList roleVector None)
  (setv _lock (threading.RLock))
  (defn __init__ [self aBasicUserRole aUserFactoryInterface]
    (import org.allbinary.business.user.UserFactoryInterface [UserFactoryInterface])
    (. (super) (__init__ aBasicUserRole aUserFactoryInterface))
    (UserRoleB.roleVector.add self)
    None)
  (defn [staticmethod] getRole [role]
    (with [UserRoleB._lock]
      (return (UserRoleB._getRole_unlocked role)))
    None)
  (defn [staticmethod] _getRole_unlocked [role]
    (import org.allbinary.business.user.role.UserRoleFactory [UserRoleFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (UserRoleFactory.getInstance)
    (when (not (. (StringValidationUtil.getInstance) (isEmpty role)))
      (setv roleVector (UserRoleB.getAll))
      (setv size (roleVector.size))
      (for [index (range 0 size)]
        (setv userRole (roleVector.get index))
        (when (= (- (> role (str userRole)) (< role (str userRole))) 0)
          (return userRole))))
    (raise (Exception (+ "Unable to get role - Unknown Role = " role))))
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
(defn _UserRoleB_roleVector []
  (import org.allbinary.util.BasicArrayList [BasicArrayList])
  (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
  (return (BasicArrayListD)))

(lazy_static UserRoleB "roleVector" _UserRoleB_roleVector)

