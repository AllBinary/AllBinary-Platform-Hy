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
; package org.allbinary.logic.system.security.licensing
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LicenseInterfaceSingleton []
  (setv #^ AbeLicenseInterface licenseInterface None)
  (defn [staticmethod] getInstance []
    (return LicenseInterfaceSingleton.licenseInterface))
  (defn [staticmethod] init [licenseInterface]
    (when (is-not licenseInterface None)
      (setv LicenseInterfaceSingleton.licenseInterface licenseInterface))
    None))

(defn _LicenseInterfaceSingleton_licenseInterface []
  (import org.allbinary.logic.system.security.licensing.AbeNoLicense [AbeNoLicense])
  (return (AbeNoLicense.getInstance)))

(lazy_static LicenseInterfaceSingleton "licenseInterface" _LicenseInterfaceSingleton_licenseInterface)

