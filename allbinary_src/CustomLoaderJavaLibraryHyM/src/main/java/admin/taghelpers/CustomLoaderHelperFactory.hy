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
; package admin.taghelpers
(import __future__ [annotations])
(import admin.taghelpers.TagHelperFactoryInterface [TagHelperFactoryInterface])
(defclass CustomLoaderHelperFactory [TagHelperFactoryInterface]
  (setv #^ str CLASSNAME "admin.taghelpers.CustomLoaderHelper")
  (setv #^ str FACTORYNAME "CustomLoaderHelperFactory")
  (defn __init__ [self]
    None)
  (defn getInstance_j2 [self hashMap pageContext]
    (import admin.taghelpers.HelperFactory [HelperFactory])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory [ServiceClientInformationInterfaceFactory])
    (setv abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
    (return (HelperFactory.getInstance abeClientInformation CustomLoaderHelperFactory.FACTORYNAME CustomLoaderHelperFactory.CLASSNAME hashMap pageContext)))
  (defn getInstance_j1 [self abeClientInformation]
    (import admin.taghelpers.HelperFactory [HelperFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (return (HelperFactory.getInstance abeClientInformation CustomLoaderHelperFactory.FACTORYNAME CustomLoaderHelperFactory.CLASSNAME)))
  (defn getInstance [self #* args]
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory import ServiceClientInformationInterfaceFactory

