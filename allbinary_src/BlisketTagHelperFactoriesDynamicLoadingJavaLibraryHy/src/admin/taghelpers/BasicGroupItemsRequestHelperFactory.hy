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
(defclass BasicGroupItemsRequestHelperFactory [TagHelperFactoryInterface]
  (setv #^ str CLASSNAME "admin.taghelpers.BasicGroupItemsRequestHelper")
  (setv #^ str FACTORYNAME "BasicGroupItemsRequestHelperFactory")
  (defn __init__ [self]
    None)
  (defn getInstance [self hashMap pageContext]
    (import admin.taghelpers.HelperFactory [HelperFactory])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (return (HelperFactory.getInstance BasicGroupItemsRequestHelperFactory.FACTORYNAME BasicGroupItemsRequestHelperFactory.CLASSNAME hashMap pageContext))))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException

