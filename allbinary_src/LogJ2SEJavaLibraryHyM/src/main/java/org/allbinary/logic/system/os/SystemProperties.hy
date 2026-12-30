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
; package org.allbinary.logic.system.os
(import __future__ [annotations])
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import os)
(import platform)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass SystemProperties []
  (setv #^ SystemProperties instance None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.OS_NAME "os.name")
    (setv self.OS_ARCH "os.arch")
    (setv self.OS_VERSION "os.version")
    (setv self.USER_HOME "user.home")
    None)
  (defn [staticmethod] getInstance []
    (return SystemProperties.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getName [self]
    (return (System.getProperty self.OS_NAME)))
  (defn getArch [self]
    (return (System.getProperty self.OS_ARCH)))
  (defn getVersion [self]
    (return (System.getProperty self.OS_VERSION)))
  (defn getUserHomePath [self]
    (return (System.getProperty self.USER_HOME)))
  (defn getJavaHome [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (try
      (return (System.getProperty "java.java.home"))
      (except [e Exception]
        (PreLogUtil.putOE self.commonStrings.EXCEPTION self "getJavaHome()" e)
        (return (. (StringUtil.getInstance) NULL_STRING))))
    None)
  (defn getTempDir [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (try
      (return (System.getProperty "java.io.tmpdir"))
      (except [e Exception]
        (PreLogUtil.putOE self.commonStrings.EXCEPTION self "getTempDir()" e)
        (return (. (StringUtil.getInstance) NULL_STRING))))
    None)
  (defn getLibraryPath [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (try
      (return (System.getProperty "java.library.path"))
      (except [e Exception]
        (PreLogUtil.putOE self.commonStrings.EXCEPTION self "getLibraryPath()" e)
        (return (. (StringUtil.getInstance) NULL_STRING))))
    None)
  (defn getClassPath [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (try
      (return (System.getProperty "java.class.path"))
      (except [e Exception]
        (PreLogUtil.putOE self.commonStrings.EXCEPTION self "getClassPath()" e)
        (return (. (StringUtil.getInstance) NULL_STRING))))
    None)
  (defn getUserHome [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (try
      (return (System.getProperty "user.home"))
      (except [e Exception]
        (PreLogUtil.putOE self.commonStrings.EXCEPTION self "getUserHome()" e)
        (return (. (StringUtil.getInstance) NULL_STRING))))
    None)
  (defn getUserDir [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (try
      (return (System.getProperty "user.dir"))
      (except [e Exception]
        (PreLogUtil.putOE self.commonStrings.EXCEPTION self "getUserDir()" e)
        (return (. (StringUtil.getInstance) NULL_STRING))))
    None)
  (defn printUsage [self #^ object anyType]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (print (if (is-not (setx _js (str (. (StringMaker) (append "Usage: java -cp ") (append (self.getClassPath)) (append (. (CommonSeps.getInstance) SPACE)) (append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType))))))) None) _js "null"))
    None))

; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _SystemProperties_instance []
  (return (SystemProperties)))

(lazy_static SystemProperties "instance" _SystemProperties_instance)

