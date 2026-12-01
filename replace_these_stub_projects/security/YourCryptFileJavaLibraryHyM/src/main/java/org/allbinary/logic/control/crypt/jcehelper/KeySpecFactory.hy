; 
; AllBinary Open License Version 1 
; Copyright (c) 2002 AllBinary 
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
; package org.allbinary.logic.control.crypt.jcehelper
(import __future__ [annotations])
(defclass KeySpecFactory []
  (setv #^ str DES "DES")
  (setv #^ str DESEDE "DESede")
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance [algorithm keyData]
    (return None)))

; from java.security.spec.KeySpec import KeySpec

