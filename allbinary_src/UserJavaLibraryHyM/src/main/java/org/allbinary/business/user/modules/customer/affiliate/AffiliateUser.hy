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
; package org.allbinary.business.user.modules.customer.affiliate
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.business.user.modules.User [User])
(defclass [java_inherited_overloads] AffiliateUser [User]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "affiliateSales" None))
    None)
  (defn _init_fields [self]
    (when (not-in "affiliateSales" (vars self))
      (setv self.affiliateSales None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor0 [self]
    (__class__._java_defaults self)
    (import org.allbinary.business.advertisement.affiliate.sales.AffiliateSales [AffiliateSales])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.affiliateSales (AffiliateSales))
    None)
  (defn _constructor1 [self #^ HashMap userHashMap]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.advertisement.affiliate.sales.AffiliateSales [AffiliateSales])
    (. (super) (__init__ userHashMap))
    (__class__._init_fields self)
    (setv self.affiliateSales (AffiliateSales))
    None)
  (defn validateSession [self #^ WeblisketSessionInterface weblisketSession]
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface [WeblisketSessionInterface])
    (java_super_call (super) "validateSession" weblisketSession)
    (self.updateSession weblisketSession)
    None)
  (defn updateSession [self #^ WeblisketSessionInterface weblisketSession]
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface [WeblisketSessionInterface])
    (weblisketSession.setStoreName (self.getPermissions))
    None)
  (defn isSessionValid [self]
    (return (java_predicate self.affiliateSales "isValid"))))

; from java.util.HashMap import HashMap
; from org.allbinary.business.advertisement.affiliate.sales.AffiliateSales import AffiliateSales
; from org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface import WeblisketSessionInterface

