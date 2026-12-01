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
; package org.allbinary.data.tables
; Java interface
(import __future__ [annotations])
(defclass TableMappingInterface []
  (defn getKey [self]
    (raise (NotImplementedError)))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (raise (NotImplementedError))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList

