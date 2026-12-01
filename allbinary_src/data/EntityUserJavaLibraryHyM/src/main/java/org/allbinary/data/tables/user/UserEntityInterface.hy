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
(import org.allbinary.data.tables.BasicDataTableInterface [BasicDataTableInterface])
; Java interface
(defclass [java_inherited_overloads] UserEntityInterface [BasicDataTableInterface]
  (defn getAdministrators [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn getStoreManagers [self storeFrontInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (raise (NotImplementedError)))
  (defn getCustomers [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn getUsersWithRole [self userRole]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.user.role.UserRole [UserRole])
    (raise (NotImplementedError)))
  (defn getUsers [self storeFrontInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (raise (NotImplementedError)))
  (defn getUser [self userName]
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (raise (NotImplementedError)))
  (defn login [self userName password]
    (raise (NotImplementedError)))
  (defn deleteWhere [self key value]
    (raise (NotImplementedError)))
  (defn insert [self values]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn update [self userName updatedValues]
    (import java.util.HashMap [HashMap])
    (raise (NotImplementedError))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.UserInterface import UserInterface
; from org.allbinary.business.user.role.UserRole import UserRole

