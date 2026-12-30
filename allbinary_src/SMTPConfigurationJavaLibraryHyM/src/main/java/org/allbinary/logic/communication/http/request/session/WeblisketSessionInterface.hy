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
; package org.allbinary.logic.communication.http.request.session
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; Java interface
(defclass WeblisketSessionInterface []
  (defn clear [self]
    (raise (NotImplementedError)))
  (defn getAttempts [self]
    (raise (NotImplementedError)))
  (defn getAuthentication [self]
    (raise (NotImplementedError)))
  (defn getCreationTime [self]
    (raise (NotImplementedError)))
  (defn getId [self]
    (raise (NotImplementedError)))
  (defn getLastAccessedTime [self]
    (raise (NotImplementedError)))
  (defn getOrder [self]
    (import org.allbinary.business.user.commerce.inventory.order.OrderInterface [OrderInterface])
    (raise (NotImplementedError)))
  (defn getPassword [self]
    (raise (NotImplementedError)))
  (defn getPaymentMethod [self]
    (raise (NotImplementedError)))
  (defn getRole [self]
    (import org.allbinary.business.user.role.UserRole [UserRole])
    (raise (NotImplementedError)))
  (defn getStoreName [self]
    (raise (NotImplementedError)))
  (defn getTimeout [self]
    (raise (NotImplementedError)))
  (defn getUserName [self]
    (raise (NotImplementedError)))
  (defn getWebAppPath [self]
    (raise (NotImplementedError)))
  (defn removeBasket [self]
    (raise (NotImplementedError)))
  (defn setAttempts [self #^ int value]
    (raise (NotImplementedError)))
  (defn setAuthenticated_j0 [self]
    (raise (NotImplementedError)))
  (defn setAuthenticated_j1 [self #^ bool value]
    (raise (NotImplementedError)))
  (defn setAuthenticated [self #* args]
    (setv implementation (__class__.__dict__.get (+ "setAuthenticated_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (setAuthenticated #* args))))
  (defn setPassword [self #^ str password]
    (raise (NotImplementedError)))
  (defn setPaymentMethod [self #^ str value]
    (raise (NotImplementedError)))
  (defn setRole [self #^ UserRole aRole]
    (import org.allbinary.business.user.role.UserRole [UserRole])
    (raise (NotImplementedError)))
  (defn setStoreName [self #^ str value]
    (raise (NotImplementedError)))
  (defn setTimeout [self #^ str value]
    (raise (NotImplementedError)))
  (defn setUserName [self #^ str userName]
    (raise (NotImplementedError))))

; from org.allbinary.business.user.commerce.inventory.order.OrderInterface import OrderInterface
; from org.allbinary.business.user.role.UserRole import UserRole

