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
; package org.allbinary.business.installer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.business.installer.InitDb [InitDb])
;Warning you must have sql root access
(defclass [java_inherited_overloads] DynamicInitDb [InitDb]
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 2)
        (__class__._constructor2 self #* args))
    None)
  (defn _constructor1 [self #^ AbeClientInformationInterface abeClientInformation]
    (import org.allbinary.business.init.db.InitDbHelperFactory [InitDbHelperFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (. (super) (__init__))
    (self.setHelper (InitDbHelperFactory.getInstance abeClientInformation))
    None)
  (defn _constructor2 [self #^ AbeClientInformationInterface abeClientInformation #^ DatabaseConnectionInfoInterface databaseConnectionInfoInterface]
    (import org.allbinary.business.init.db.DatabaseConnectionInfoInterface [DatabaseConnectionInfoInterface])
    (import org.allbinary.business.init.db.InitDbHelperFactory [InitDbHelperFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (. (super) (__init__))
    (self.setHelper (InitDbHelperFactory.getInstance abeClientInformation databaseConnectionInfoInterface))
    None))

; from org.allbinary.business.init.db.DatabaseConnectionInfoInterface import DatabaseConnectionInfoInterface
; from org.allbinary.business.init.db.InitDbHelperFactory import InitDbHelperFactory
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException

