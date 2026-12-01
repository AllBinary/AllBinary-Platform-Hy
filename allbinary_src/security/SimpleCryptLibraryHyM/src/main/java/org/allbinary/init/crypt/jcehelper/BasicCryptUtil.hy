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
  (defn getDecryptedInputStream [self inputStream cryptInterface]
    (import java.io.ByteArrayInputStream [ByteArrayInputStream])
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (import java.io.InputStream [InputStream])
    (setv buffer (ByteArrayOutputStream))
    (setv ch 0)
    (while True
      (setv ch (inputStream.read))
      (when (= ch (- 1))
        (break))
      (buffer.write ch))
    (setv decrypted (cryptInterface.decrypt (buffer.toByteArray)))
    (setv decryptedString (. (bytes decrypted) (decode)))
    (setv index (decryptedString.find self.XML_START))
    (when (> index 0)
      (setv decryptedString (cut decryptedString index None None)))
    (return (ByteArrayInputStream (self.tsUtil.getByteArray decryptedString)))))

; from java.io.ByteArrayInputStream import ByteArrayInputStream
; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
; from java.io.InputStream import InputStream
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
(defn _BasicCryptUtil_instance []
  (return (BasicCryptUtil)))

(lazy_static BasicCryptUtil "instance" _BasicCryptUtil_instance)

