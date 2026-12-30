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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.midlet.DemoGameMidlet [DemoGameMidlet])
(defclass [java_inherited_overloads] SpecialDemoGameMidlet [DemoGameMidlet]
  (defn __init__ [self #^ ClientInformationFactory clientInformationFactory #^ LicenseLoadingType licenseLoadingType #^ LicensedDemoSetupFactory demoSetupFactory #^ LicenseCheckRunnableFactory licenseCheckRunnableFactory]
    (import org.allbinary.logic.system.security.licensing.ClientInformationFactory [ClientInformationFactory])
    (. (super) (__init__ clientInformationFactory))
    None)
  (defn initView [self]
    None)
  (defn preInit [self]
    (import org.allbinary.logic.system.security.licensing.LicenseServerInitFileUtil [LicenseServerInitFileUtil])
    (. (LicenseServerInitFileUtil) (init))
    None))

; from org.allbinary.logic.system.security.licensing.ClientInformationFactory import ClientInformationFactory
; from org.allbinary.logic.system.security.licensing.LicenseServerInitFileUtil import LicenseServerInitFileUtil

