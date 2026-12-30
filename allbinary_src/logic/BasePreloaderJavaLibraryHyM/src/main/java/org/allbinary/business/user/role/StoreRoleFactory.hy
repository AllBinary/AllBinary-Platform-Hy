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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass StoreRoleFactory []
  (setv #^ StoreRoleFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.roles (BasicArrayListD))
    (setv self.subscriberRoles (BasicArrayListD))
    (setv self.wholesaleRoles (BasicArrayListD))
    None)
  (defn [staticmethod] getInstance []
    (return StoreRoleFactory.instance))
  (defn __init__ [self]
    (import org.allbinary.business.user.role.BasicUserRoleFactory [BasicUserRoleFactory])
    (__class__._init_fields self)
    (setv basicUserRoleFactory (BasicUserRoleFactory.getInstance))
    (self.roles.add basicUserRoleFactory.CUSTOMER)
    (self.roles.add basicUserRoleFactory.SUBSCRIBERCUSTOMER)
    (self.roles.add basicUserRoleFactory.WHOLESALECUSTOMER)
    (self.subscriberRoles.add basicUserRoleFactory.SUBSCRIBERCUSTOMER)
    (self.wholesaleRoles.add basicUserRoleFactory.WHOLESALECUSTOMER)
    None)
  (defn getRoles [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.roles))
  (defn getSubscriberRoles [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.subscriberRoles))
  (defn getWholesaleRoles [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.wholesaleRoles)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _StoreRoleFactory_instance []
  (return (StoreRoleFactory)))

(lazy_static StoreRoleFactory "instance" _StoreRoleFactory_instance)

