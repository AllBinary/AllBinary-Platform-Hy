; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
(defclass TagHelperFactory [TagHelperFactoryInterface]
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance [self hashMap pageContext]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (raise (RuntimeError))))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.string.CommonStrings import CommonStrings

