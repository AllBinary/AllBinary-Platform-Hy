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
  (defn getStackTrace [self e]
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (import java.io.PrintStream [PrintStream])
    (when (is-not e None)
      (setv byteArrayOutputStream (ByteArrayOutputStream))
      (setv printStream (PrintStream byteArrayOutputStream))
      (printStream.print (. "" (join (traceback.format_exception e))))
      (setv output (str byteArrayOutputStream))
      (return (str output)))
    (return self.NONE)))

; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
; from java.io.PrintStream import PrintStream
(defn _ExceptionUtil_instance []
  (return (ExceptionUtil)))

(lazy_static ExceptionUtil "instance" _ExceptionUtil_instance)
(defn _ExceptionUtil_PRETEND_EXCEPTION []
  (return (Exception "Not Really An Exception")))

(lazy_static ExceptionUtil "PRETEND_EXCEPTION" _ExceptionUtil_PRETEND_EXCEPTION)

