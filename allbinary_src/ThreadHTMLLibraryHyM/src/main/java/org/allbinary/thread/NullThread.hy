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
; package org.allbinary.thread
(import __future__ [annotations])
(import java.lang.JavaThread [JavaThread])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass NullThread []
  (setv #^ JavaThread NULL_THREAD None))

; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _NullThread_NULL_THREAD []
  (import org.allbinary.thread.NullRunnable [NullRunnable])
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (JavaThread :target (. (NullRunnable.getInstance) run) :name (. (StringUtil.getInstance) EMPTY_STRING))))

(lazy_static NullThread "NULL_THREAD" _NullThread_NULL_THREAD)

