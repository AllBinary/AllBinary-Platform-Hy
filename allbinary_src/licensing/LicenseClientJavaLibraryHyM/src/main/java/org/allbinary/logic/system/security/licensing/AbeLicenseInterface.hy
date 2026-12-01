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
; Java interface
(import __future__ [annotations])
(defclass AbeLicenseInterface []
  (defn hasKey [self]
    (raise (NotImplementedError)))
  (defn getKey [self keyName]
    (raise (NotImplementedError)))
  (defn getLicenseId [self]
    (raise (NotImplementedError)))
  (defn getServers [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn getSpecial [self]
    (raise (NotImplementedError)))
  (defn getLicenseType [self]
    (raise (NotImplementedError)))
  (defn isValid [self]
    (raise (NotImplementedError)))
  (defn toString [self]
    (raise (NotImplementedError)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.util.BasicArrayList import BasicArrayList

