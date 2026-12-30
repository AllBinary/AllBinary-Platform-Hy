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
; package org.allbinary.data.tables.user
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.data.tables.BasicDataTableInterface [BasicDataTableInterface])
; Java interface
(defclass [java_inherited_overloads] UserEntityInterface [BasicDataTableInterface]
  (defn getAdministrators [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn getStoreManagers [self #^ StoreFrontInterface storeFrontInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (raise (NotImplementedError)))
  (defn getCustomers [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn getUsersWithRole [self #^ UserRole userRole]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.user.role.UserRole [UserRole])
    (raise (NotImplementedError)))
  (defn getUsers [self #^ StoreFrontInterface storeFrontInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (raise (NotImplementedError)))
  (defn getUser [self #^ str userName]
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (raise (NotImplementedError)))
  (defn login [self #^ str userName #^ str password]
    (raise (NotImplementedError)))
  (defn deleteWhere [self #^ str key #^ str value]
    (raise (NotImplementedError)))
  (defn insert [self #^ BasicArrayList values]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn update [self #^ str userName #^ HashMap updatedValues]
    (import java.util.HashMap [HashMap])
    (raise (NotImplementedError))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.UserInterface import UserInterface
; from org.allbinary.business.user.role.UserRole import UserRole

