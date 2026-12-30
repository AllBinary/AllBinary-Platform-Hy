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
; package org.allbinary.business.user.commerce.money.payment.types
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AuthorizationTypeFactory []
  (setv #^ AuthorizationTypeFactory instance None)
  (defn _init_fields [self]
    (setv self.NONE (AuthorizationType "None"))
    (setv self.VOICE (AuthorizationType "Voice"))
    (setv self.RETINAL (AuthorizationType "Retinal"))
    (setv self.IMAGE (AuthorizationType "Image"))
    (setv self.DNA (AuthorizationType "DNA"))
    (setv self.PRINT (AuthorizationType "Print"))
    (setv self.CHIP (AuthorizationType "Chip"))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return AuthorizationTypeFactory.instance)))

(import org.allbinary.business.user.commerce.money.payment.types.AuthorizationType [AuthorizationType])
(defn _AuthorizationTypeFactory_instance []
  (return (AuthorizationTypeFactory)))

(lazy_static AuthorizationTypeFactory "instance" _AuthorizationTypeFactory_instance)

