; 
; AllBinary Open License Version 1 
; Copyright (c) 2007 AllBinary 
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
; package org.allbinary.logic.util.cache
(import __future__ [annotations])
(defclass CacheType []
  (defn _init_fields [self]
    (when (not-in "vendor" (vars self))
      (setv self.vendor None))
    (when (not-in "type_" (vars self))
      (setv self.type_ None))
    None)
  (defn __init__ [self vendor type_]
    (__class__._init_fields self)
    (setv self.vendor vendor)
    (setv self.type_ type_)
    None)
  (defn getVendor [self]
    (return self.vendor))
  (defn getType [self]
    (return self.type_))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "CacheType: Vendor: ")
    (stringBuffer.append (self.getVendor))
    (stringBuffer.append " Type: ")
    (stringBuffer.append (self.getType))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringMaker import StringMaker

