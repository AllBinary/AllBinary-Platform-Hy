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
; package org.allbinary.business.init.db
(import __future__ [annotations])
(defclass InitDbHelperFactory []
  (setv #^ str CLASSNAME "org.allbinary.business.installer.InitDbCrypted")
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance_j2 [abeClientInformation databaseConnectionInfoInterface]
    (import org.allbinary.logic.system.loader.AbeFactory [AbeFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (setv params (* [None] 1))
    (setv classes (* [None] 1))
    (setv (get classes 0) DatabaseConnectionInfoInterface)
    (setv (get params 0) databaseConnectionInfoInterface)
    (setv anyType (. (AbeFactory.getInstance) (getInstance abeClientInformation InitDbHelperFactory.CLASSNAME classes params)))
    (return anyType))
  (defn [staticmethod] getInstance_j1 [abeClientInformation]
    (import org.allbinary.logic.system.loader.AbeFactory [AbeFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (setv anyType (. (AbeFactory.getInstance) (getInstance abeClientInformation InitDbHelperFactory.CLASSNAME None None)))
    (return anyType))
  (defn [staticmethod] getInstance [#* args]
    (return ((getattr InitDbHelperFactory (+ "getInstance_j" (str (len args)))) #* args))))

; from org.allbinary.logic.system.loader.AbeFactory import AbeFactory
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException

