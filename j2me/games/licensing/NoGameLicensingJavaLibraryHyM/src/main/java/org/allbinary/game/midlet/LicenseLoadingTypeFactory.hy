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
; package org.allbinary.game.midlet
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LicenseLoadingTypeFactory []
  (setv #^ LicenseLoadingTypeFactory instance None)
  (defn _init_fields [self]
    (setv self.INITIAL_LOADING (LicenseLoadingType "Initial Loading"))
    (setv self.GAME_START (LicenseLoadingType "Game Start"))
    (setv self.LOGIN (LicenseLoadingType "Login"))
    (setv self.OTHER (LicenseLoadingType "Other/Usually The First Non Demo Level"))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getIntance []
    (return LicenseLoadingTypeFactory.instance)))

(import org.allbinary.game.midlet.LicenseLoadingType [LicenseLoadingType])
(defn _LicenseLoadingTypeFactory_instance []
  (return (LicenseLoadingTypeFactory)))

(lazy_static LicenseLoadingTypeFactory "instance" _LicenseLoadingTypeFactory_instance)

