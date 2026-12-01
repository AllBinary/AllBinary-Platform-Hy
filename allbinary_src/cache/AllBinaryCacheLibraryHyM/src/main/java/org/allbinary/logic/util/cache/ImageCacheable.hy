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
; package org.allbinary.logic.util.cache
(import __future__ [annotations])
(defclass ImageCacheable []
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.name (. (StringUtil.getInstance) EMPTY_STRING))
    None)
  (defn __init__ [self name anyType]
    (__class__._init_fields self)
    None)
  (defn getKey [self]
    (return self.name))
  (defn toString [self]
    (return self.name))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringUtil import StringUtil

