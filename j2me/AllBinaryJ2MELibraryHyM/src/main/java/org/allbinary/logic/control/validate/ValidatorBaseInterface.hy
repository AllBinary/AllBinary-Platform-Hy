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
; package org.allbinary.logic.control.validate
; Java interface
(import __future__ [annotations])
(defclass ValidatorBaseInterface []
  (defn isValid [self]
    (raise (NotImplementedError)))
  (defn validationInfo [self]
    (raise (NotImplementedError)))
  (defn toHashtable [self]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (raise (NotImplementedError)))
  (defn toList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError))))

; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList

