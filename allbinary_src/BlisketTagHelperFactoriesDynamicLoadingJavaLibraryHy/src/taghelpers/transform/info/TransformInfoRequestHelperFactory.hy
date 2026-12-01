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
; package taghelpers.transform.info
(import __future__ [annotations])
(import admin.taghelpers.TagHelperFactoryInterface [TagHelperFactoryInterface])
(defclass TransformInfoRequestHelperFactory [TagHelperFactoryInterface]
  (setv #^ str CLASSNAME "taghelpers.transform.info.TransformInfoRequestHelper")
  (setv #^ str FACTORYNAME "TransformInfoRequestHelperFactory")
  (defn __init__ [self]
    None)
  (defn getInstance [self hashMap pageContext]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import admin.taghelpers.HelperFactory [HelperFactory])
    (return (HelperFactory.getInstance TransformInfoRequestHelperFactory.FACTORYNAME TransformInfoRequestHelperFactory.CLASSNAME hashMap pageContext))))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from admin.taghelpers.HelperFactory import HelperFactory

