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
; package org.allbinary.business.context.modules.storefront.statistics.users
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsInterface [StoreFrontUsersStatisticsInterface])
(defclass StoreFrontUsersStatistics [StoreFrontUsersStatisticsInterface]
  (defn _init_fields [self]
    (when (not-in "totalNumberOfUsers" (vars self))
      (setv self.totalNumberOfUsers None))
    (when (not-in "totalUsersByRoleHashMap" (vars self))
      (setv self.totalUsersByRoleHashMap None))
    None)
  (defn __init__ [self #^ StoreFrontInterface storeFrontInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (import org.allbinary.business.user.role.UserRole [UserRole])
    (import org.allbinary.data.tables.user.UserEntityFactory [UserEntityFactory])
    (import org.allbinary.data.tables.user.UserEntityInterface [UserEntityInterface])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (__class__._init_fields self)
    (setv self.totalUsersByRoleHashMap (. (StdUtil.getInstance) (createHashMap)))
    (setv userEntityInterface (UserEntityFactory.getInstance))
    (setv userVector (userEntityInterface.getCustomers))
    (setv self.totalNumberOfUsers (int (userVector.size)))
    (setv size (userVector.size))
    (for [index (range 0 size)]
      (setv userInterface (userVector.get index))
      (setv nextUserRole (userInterface.getRole))
      (setv currentNumberOfUsersForRole (self.getNewTotal nextUserRole))
      (self.totalUsersByRoleHashMap.put nextUserRole currentNumberOfUsersForRole))
    None)
  (defn getNewTotal [self #^ UserRole userRole]
    (import org.allbinary.business.user.role.UserRole [UserRole])
    (setv numberOfUsersForRoleLong (self.totalUsersByRoleHashMap.get userRole))
    (when (is numberOfUsersForRoleLong None)
      (setv numberOfUsersForRoleLong (int 0)))
    (return (int (if (and (<= (setx _jw (+ (int numberOfUsersForRoleLong) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))))
  (defn getNumberOfUsers [self]
    (return self.totalNumberOfUsers))
  (defn getNumberOfUsersByRole [self #^ str role]
    (setv totalForRole (self.totalUsersByRoleHashMap.get role))
    (return totalForRole))
  (defn toHashMap [self]
    (import org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsData [StoreFrontUsersStatisticsData])
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.business.user.role.UserRole [UserRole])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put (. (StoreFrontUsersStatisticsData.getInstance) NUMBEROFUSERS) (str (self.getNumberOfUsers)))
    (setv setOfUserRoles (self.totalUsersByRoleHashMap.keySet))
    (setv nextUserRole None)
    (setv userRoleArray (setOfUserRoles.toArray))
    (setv size (len userRoleArray))
    (for [index (range 0 size)]
      (setv nextUserRole (get userRoleArray index))
      (setv totalForRole (self.totalUsersByRoleHashMap.get nextUserRole))
      (hashMap.put (str nextUserRole) (str totalForRole)))
    (return hashMap))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return None))
  (defn getKey [self]
    (return None)))

; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.UserInterface import UserInterface
; from org.allbinary.business.user.role.UserRole import UserRole
; from org.allbinary.data.tables.user.UserEntityFactory import UserEntityFactory
; from org.allbinary.data.tables.user.UserEntityInterface import UserEntityInterface
; from org.allbinary.logic.StdUtil import StdUtil

