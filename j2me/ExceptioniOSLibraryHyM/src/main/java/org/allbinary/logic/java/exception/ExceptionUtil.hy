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
; package org.allbinary.logic.java.exception
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import traceback)
(import java.lang.JavaRuntimeStatic [lazy_static])
;ActualPlatform
(defclass ExceptionUtil []
  (setv #^ ExceptionUtil instance None)
  (defn _init_fields [self]
    (setv self.PRETEND_EXCEPTION (Exception "Not Really An Exception"))
    (setv self.NONE "No Stack Trace")
    None)
  (defn [staticmethod] getInstance []
    (return ExceptionUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getStackTrace [self #^ BaseException e]
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (when (is-not e None)
      (setv bs (ByteArrayOutputStream))
      (traceback.print_exception e)
      (setv output (str bs))
      (when (is-not output None)
        (return (java_new_string output))))
    (return self.NONE)))

; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
(defn _ExceptionUtil_instance []
  (return (ExceptionUtil)))

(lazy_static ExceptionUtil "instance" _ExceptionUtil_instance)

