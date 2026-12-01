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
(import org.allbinary.game.midlet.DemoGameMidlet [DemoGameMidlet])
(defclass [java_inherited_overloads] SpecialDemoGameMidlet [DemoGameMidlet]
  (defn __init__ [self clientInformationFactory licenseLoadingType demoSetupFactory licenseCheckRunnableFactory]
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

