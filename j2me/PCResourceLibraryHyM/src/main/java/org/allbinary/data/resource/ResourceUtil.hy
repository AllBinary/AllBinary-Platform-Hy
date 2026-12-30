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
; package org.allbinary.data.resource
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.ClassLoader [ClassLoader])
(import java.lang.JavaRuntimeStatic [lazy_static])
;J2SE - PC
(defclass ResourceUtil []
  (setv #^ ResourceUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.path (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.ext (. (StringUtil.getInstance) EMPTY_STRING))
    None)
  (defn [staticmethod] getInstance []
    (return ResourceUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn setLoadingPaths [self #^ str path #^ str ext]
    (setv self.path path)
    (setv self.ext ext)
    None)
  (defn setClassLoader [self #^ ClassLoader classLoader]
    None)
  (defn getResourceAsStream [self #^ str resource]
    (import java.io.InputStream [InputStream])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv inputStream (self.getResourceAsStreamAtStart resource 2))
    (when (is inputStream None)
      (setv inputStream (self.getResourceAsStreamAtStart resource 1))
      (when (is inputStream None)
        (raise (Exception (str (. (StringMaker) (append "Unable to obtain: ") (append resource)))))))
    (return inputStream))
  (defn getResourceAsStreamAtStart [self #^ str resource #^ int startIndex]
    (import java.io.ByteArrayInputStream [ByteArrayInputStream])
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (import java.io.FileInputStream [FileInputStream])
    (import java.io.InputStream [InputStream])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv inputStream (FileInputStream (str (. (StringMaker) (append self.path) (append resource) (append self.ext)))))
    (when (is-not inputStream None)
      (setv byteArray (* [0] (inputStream.available)))
      (. (StreamUtil.getInstance) (getByteArray inputStream (ByteArrayOutputStream) byteArray))
      (return (ByteArrayInputStream byteArray)))
    (return inputStream))
  (defn addResource [self #^ str resource #^ int value]
    None))

; from java.io.ByteArrayInputStream import ByteArrayInputStream
; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
; from java.io.FileInputStream import FileInputStream
; from java.io.InputStream import InputStream
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.StreamUtil import StreamUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _ResourceUtil_instance []
  (return (ResourceUtil)))

(lazy_static ResourceUtil "instance" _ResourceUtil_instance)

