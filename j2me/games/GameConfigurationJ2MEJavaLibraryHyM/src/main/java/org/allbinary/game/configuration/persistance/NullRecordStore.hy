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
; package org.allbinary.game.configuration.persistance
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import javax.microedition.rms.RecordStore [RecordStore])
(defclass [java_inherited_overloads] NullRecordStore [RecordStore]
  (setv #^ NullRecordStore NULL_RECORD_STORE None)
  (defn __init__ [self]
    (. (super) (__init__))
    None))

(defn _NullRecordStore_NULL_RECORD_STORE []
  (return (NullRecordStore)))

(lazy_static NullRecordStore "NULL_RECORD_STORE" _NullRecordStore_NULL_RECORD_STORE)

