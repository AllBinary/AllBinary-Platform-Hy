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
; package org.allbinary
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_equals])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import gc)
(import java.lang.JavaRuntimeStatic [lazy_static])
;None - Do not use
(defclass TsUtil []
  (setv #^ TsUtil instance None)
  (defn [staticmethod] getInstance []
    (return TsUtil.instance))
  (defn hashCode [self #^ object anyType]
    (return (hash anyType)))
  (defn waitFor [self #^ object any #^ long timeoutMillis]
    (setv anyType any)
    (java_wait anyType timeoutMillis)
    None)
  (defn getRecord [self #^ object anyType #^ int recordId]
    (return (* [0] 0)))
  (defn compareTo [self #^ str a #^ str b]
    (return (java_compare_to a b)))
  (defn equalIgnoreCase [self #^ str a #^ str b]
    (return (= (a.lower) (. (str b) (lower)))))
  (defn equalsNotstring [self #^ object anyType #^ object object2]
    (return (java_equals anyType object2)))
  (defn toNumberFromChar [self #^ str value]
    (return (ord value)))
  (defn toNumber [self #^ int value]
    (return value))
  (defn getByteArray [self #^ str string]
    (return (java_get_bytes string)))
  (defn isItemListener [self #^ object owner]
    (return False))
  (defn printAvailableMethods [self #^ object anyType]
    None)
  (defn gc [self]
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (gc))
    None))

(defn _TsUtil_instance []
  (return (TsUtil)))

(lazy_static TsUtil "instance" _TsUtil_instance)

