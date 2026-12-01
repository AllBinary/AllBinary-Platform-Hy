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
; package org.allbinary.logic.system.security
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AbCryptUtil []
  (setv #^ AbCryptUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (setv self.streamUtil (StreamUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return AbCryptUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn decrypt [self inputStream key]
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (import java.io.InputStream [InputStream])
    (import org.allbinary.logic.system.security.crypt.jcehelper.AbCrypt [AbCrypt])
    (import org.allbinary.logic.system.security.crypt.jcehelper.KeySpecFactory [KeySpecFactory])
    (setv outputStream None)
    (try
      (setv outputStream (self.streamUtil.get inputStream (ByteArrayOutputStream) (* [0] 16384)))
      (setv abCrypt (AbCrypt (. (KeySpecFactory.getInstance) DESEDE)))
      (abCrypt.init key)
      (return (abCrypt.decrypt (outputStream.toByteArray)))
      (finally
        (self.streamUtil.close outputStream)
        (self.streamUtil.close inputStream)))
    None))

; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
; from java.io.InputStream import InputStream
; from org.allbinary.logic.io.StreamUtil import StreamUtil
; from org.allbinary.logic.system.security.crypt.jcehelper.AbCrypt import AbCrypt
; from org.allbinary.logic.system.security.crypt.jcehelper.KeySpecFactory import KeySpecFactory
(defn _AbCryptUtil_instance []
  (return (AbCryptUtil)))

(lazy_static AbCryptUtil "instance" _AbCryptUtil_instance)

