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
; package org.allbinary.system
(import __future__ [annotations])
(import java.lang.Runtime [Runtime])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
;ActualPlatform
(defclass Memory []
  (defn [staticmethod] getInfo []
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (setv maxUtilizedMemoryAvailable (. (Runtime.getRuntime) (maxMemory)))
    (setv memoryUsed (. (Runtime.getRuntime) (totalMemory)))
    (stringBuffer.append "APK Memory: Available: ")
    (stringBuffer.appendlong maxUtilizedMemoryAvailable)
    (stringBuffer.append "/")
    (stringBuffer.appendlong (int (. (Runtime.getRuntime) (maxMemory))))
    (stringBuffer.append " Used: ")
    (stringBuffer.appendlong memoryUsed)
    (stringBuffer.append " Free: ")
    (stringBuffer.appendlong (if (and (<= (setx _jw (- maxUtilizedMemoryAvailable memoryUsed)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))
    (stringBuffer.append "/")
    (stringBuffer.appendlong (int (- (. (Runtime.getRuntime) (maxMemory)) memoryUsed)))
    (return (str stringBuffer))))

; from org.allbinary.logic.string.StringMaker import StringMaker

