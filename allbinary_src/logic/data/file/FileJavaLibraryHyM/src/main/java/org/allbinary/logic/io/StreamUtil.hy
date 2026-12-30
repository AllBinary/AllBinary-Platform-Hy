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
; package org.allbinary.logic.io
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass StreamUtil []
  (setv #^ StreamUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return StreamUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn get [self #^ InputStream inputStream #^ OutputStream outputStream #^ (get list int) buffer]
    (import java.io.InputStream [InputStream])
    (import java.io.OutputStream [OutputStream])
    (setv len_ 0)
    (while True
      (setv len_ (inputStream.read buffer 0 (len buffer)))
      (if (!= len_ (- 1))
        None
        (break))
      (outputStream.write buffer 0 len_))
    (return outputStream))
  (defn getByteArray [self #^ InputStream inputStream #^ ByteArrayOutputStream outputStream2 #^ (get list int) byteArray]
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (import java.io.InputStream [InputStream])
    (setv outputStream outputStream2)
    (try
      (self.get inputStream outputStream byteArray)
      (return (outputStream.toByteArray))
      (except [e Exception]
        (raise e))
      (finally
        (self.close outputStream)))
    None)
  (defn close [self #^ Closeable closeable]
    (import java.io.Closeable [Closeable])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (when (is-not closeable None)
        (closeable.close))
      (return True)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.CLOSE e)
        (return False)))
    None))

; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
; from java.io.Closeable import Closeable
; from java.io.InputStream import InputStream
; from java.io.OutputStream import OutputStream
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _StreamUtil_instance []
  (return (StreamUtil)))

(lazy_static StreamUtil "instance" _StreamUtil_instance)

