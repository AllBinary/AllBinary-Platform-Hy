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
; package org.allbinary.init.crypt.jcehelper
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicCryptUtil []
  (setv #^ BasicCryptUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.tsUtil (TsUtil.getInstance))
    (setv self.XML_START "<?xml")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return BasicCryptUtil.instance))
  (defn getDecryptedInputStream [self #^ InputStream inputStream #^ CryptInterface cryptInterface]
    (import java.io.ByteArrayInputStream [ByteArrayInputStream])
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (import java.io.InputStream [InputStream])
    (setv buffer (ByteArrayOutputStream))
    (setv ch 0)
    (while True
      (setv ch (inputStream.read))
      (when (= ch (- 1))
        (break))
      ((if (= (. (type buffer) __name__) "ByteArrayOutputStream") (getattr buffer "write_j1" buffer.write) buffer.write) ch))
    (setv decrypted (cryptInterface.decrypt (buffer.toByteArray)))
    (setv decryptedString (java_new_string decrypted))
    (setv index (decryptedString.find self.XML_START))
    (when (> index 0)
      (setv decryptedString (java_substring decryptedString index)))
    (return (ByteArrayInputStream (self.tsUtil.getByteArray decryptedString)))))

; from java.io.ByteArrayInputStream import ByteArrayInputStream
; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
; from java.io.InputStream import InputStream
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
(defn _BasicCryptUtil_instance []
  (return (BasicCryptUtil)))

(lazy_static BasicCryptUtil "instance" _BasicCryptUtil_instance)

