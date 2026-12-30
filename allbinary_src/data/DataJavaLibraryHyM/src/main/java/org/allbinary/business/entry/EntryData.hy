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
; package org.allbinary.business.entry
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass EntryData []
  (setv #^ EntryData instance None)
  (defn _init_fields [self]
    (setv self.ID "ENTRY_ID")
    (setv self.ENCRYPTION "ENTRY_ENCRYPTION")
    (setv self.TIMECREATED "ENTRY_TIMECREATED")
    (setv self.LASTMODIFIED "ENTRY_LASTMODIFIED")
    (setv self.DEFAULT "ENTRY_DEFAULT")
    (setv self.SPECIAL "ENTRY_SPECIAL")
    (setv self.ENABLE "ENTRY_ENABLE")
    (setv self.YES "Yes")
    (setv self.NO "No")
    None)
  (defn [staticmethod] getInstance []
    (return EntryData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _EntryData_instance []
  (return (EntryData)))

(lazy_static EntryData "instance" _EntryData_instance)

