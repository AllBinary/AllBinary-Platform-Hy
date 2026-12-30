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
(import traceback)
(import java.lang.JavaRuntimeStatic [lazy_static])
;ActualPlatform
(defclass ExceptionUtil []
  (setv #^ ExceptionUtil instance None)
  (setv #^ Exception PRETEND_EXCEPTION None)
  (defn _init_fields [self]
    (setv self.NONE "No Stack Trace")
    None)
  (defn [staticmethod] getInstance []
    (return ExceptionUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getStackTrace [self #^ BaseException e]
    (when (is-not e None)
      (traceback.print_exception e))
    (return self.NONE)))

; from jsinterop.annotations.JsType import JsType
(defn _ExceptionUtil_instance []
  (return (ExceptionUtil)))

(lazy_static ExceptionUtil "instance" _ExceptionUtil_instance)
(defn _ExceptionUtil_PRETEND_EXCEPTION []
  (return (Exception "Not Really An Exception")))

(lazy_static ExceptionUtil "PRETEND_EXCEPTION" _ExceptionUtil_PRETEND_EXCEPTION)

