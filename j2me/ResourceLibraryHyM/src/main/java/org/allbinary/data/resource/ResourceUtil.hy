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
(import threading)
(import java.lang.ClassLoader [ClassLoader])
(import java.lang.JavaRuntimeStatic [lazy_static])
;J2SE - J2ME
(defclass ResourceUtil []
  (setv #^ object classLoader None)
  (setv #^ ResourceUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return ResourceUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn setLoadingPaths [self path ext]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (self.logUtil.putF (. (CommonStrings.getInstance) NOT_IMPLEMENTED) self "setLoadingPaths")
    None)
  (defn setClassLoader [self classLoader]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append "Resource Loader: ") (append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type classLoader)))))) self "setClassLoader")
    (setv ResourceUtil.classLoader classLoader)
    None)
  (defn getResourceAsStream [self resource]
    (import java.io.InputStream [InputStream])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv inputStream (self.getResourceAsStreamAtStart resource 2))
    (when (is inputStream None)
      (setv inputStream (self.getResourceAsStreamAtStart resource 1))
      (when (is inputStream None)
        (raise (Exception (str (. (StringMaker) (append "Unable to obtain: ") (append resource)))))))
    (return inputStream))
  (defn getResourceAsStreamAtStart [self resource startIndex]
    (import java.io.InputStream [InputStream])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv commonSeps (CommonSeps.getInstance))
    (setv index (resource.find commonSeps.COLON))
    (setv resourcePath (cut resource (+ index startIndex) None None))
    (setv inputStream (. (__import__ "java.lang.ClassLoader" :fromlist ["ClassLoader"]) ClassLoader (classResource (type resource) resourcePath True)))
    (when (is-not inputStream None)
      (return inputStream))
    (setv classLoader ResourceUtil.classLoader)
    (setv inputStream (classLoader.getResourceAsStream resourcePath))
    (when (is-not inputStream None)
      (return inputStream))
    (setv inputStream (. (threading.current_thread) (getContextClassLoader) (getResourceAsStream resourcePath)))
    (when (is-not inputStream None)
      (return inputStream))
    (return inputStream))
  (defn addResource [self resource value]
    None))

; from java.io.InputStream import InputStream
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _ResourceUtil_classLoader []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static ResourceUtil "classLoader" _ResourceUtil_classLoader)
(defn _ResourceUtil_instance []
  (return (ResourceUtil)))

(lazy_static ResourceUtil "instance" _ResourceUtil_instance)

