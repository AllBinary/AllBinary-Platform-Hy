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
(import java.lang.JavaRuntimeStatic [lazy_static])
(import javax.microedition.rms.RecordComparator [RecordComparator])
(defclass NullRecordComparator [RecordComparator]
  (setv #^ NullRecordComparator NULL_RECORD_COMPARATOR None)
  (defn compare [self rec1 rec2]
    (return 0)))

(defn _NullRecordComparator_NULL_RECORD_COMPARATOR []
  (return (NullRecordComparator)))

(lazy_static NullRecordComparator "NULL_RECORD_COMPARATOR" _NullRecordComparator_NULL_RECORD_COMPARATOR)

