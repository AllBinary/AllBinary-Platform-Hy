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
; package org.allbinary.globals
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FREEBLISKET_PATH_GLOBALS []
  (setv #^ FREEBLISKET_PATH_GLOBALS instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (when (not-in "INSTALLPATH" (vars self))
      (setv self.INSTALLPATH None))
    (when (not-in "XSLPATH" (vars self))
      (setv self.XSLPATH None))
    (setv self.TEMPLATEPATH (+ "template" (java_str (. (AbPathData.getInstance) SEPARATOR))))
    (setv self.STYLEPATH (+ (if (is-not self.TEMPLATEPATH None) self.TEMPLATEPATH "null") "style" (java_str (. (AbPathData.getInstance) SEPARATOR))))
    (setv self.THEMEPATH (+ (if (is-not self.STYLEPATH None) self.STYLEPATH "null") "theme" (java_str (. (AbPathData.getInstance) SEPARATOR))))
    (setv self.DBINITPATH (+ (java_str (. (PATH_GLOBALS.getInstance) INIT_PATH)) "db" (java_str (. (AbPathData.getInstance) SEPARATOR))))
    (setv self.LINEDATAPATH (+ (java_str (. (PATH_GLOBALS.getInstance) INIT_PATH)) "lineData" (java_str (. (AbPathData.getInstance) SEPARATOR))))
    (when (not-in "CONFIGURATIONPATH" (vars self))
      (setv self.CONFIGURATIONPATH None))
    (when (not-in "USERCONFIGURATIONPATH" (vars self))
      (setv self.USERCONFIGURATIONPATH None))
    (when (not-in "CONTEXTCONFIGURATIONPATH" (vars self))
      (setv self.CONTEXTCONFIGURATIONPATH None))
    (setv self.LICENSEERRORPAGE "LicensingError.jsp")
    (setv self.ERRORPAGE "Error.jsp")
    None)
  (defn [staticmethod] getInstance []
    (return FREEBLISKET_PATH_GLOBALS.instance))
  (defn __init__ [self]
    (import org.allbinary.globals.PATH_GLOBALS [PATH_GLOBALS])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (__class__._init_fields self)
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "install")
    (stringBuffer.append (. (AbPathData.getInstance) SEPARATOR))
    (setv self.INSTALLPATH (str stringBuffer))
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append (. (PATH_GLOBALS.getInstance) INIT_PATH))
    (stringBuffer.append "views")
    (stringBuffer.append (. (AbPathData.getInstance) SEPARATOR))
    (setv self.XSLPATH (str stringBuffer))
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append self.XSLPATH)
    (stringBuffer.append "configuration")
    (stringBuffer.append (. (AbPathData.getInstance) SEPARATOR))
    (setv self.CONFIGURATIONPATH (str stringBuffer))
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append self.CONFIGURATIONPATH)
    (stringBuffer.append "user")
    (stringBuffer.append (. (AbPathData.getInstance) SEPARATOR))
    (setv self.USERCONFIGURATIONPATH (str stringBuffer))
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append self.CONFIGURATIONPATH)
    (stringBuffer.append "context")
    (stringBuffer.append (. (AbPathData.getInstance) SEPARATOR))
    (setv self.CONTEXTCONFIGURATIONPATH (str stringBuffer))
    (stringBuffer.delete 0 (stringBuffer.length))
    None))

; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringMaker import StringMaker
(import org.allbinary.globals.PATH_GLOBALS [PATH_GLOBALS])
(defn _FREEBLISKET_PATH_GLOBALS_instance []
  (return (FREEBLISKET_PATH_GLOBALS)))

(lazy_static FREEBLISKET_PATH_GLOBALS "instance" _FREEBLISKET_PATH_GLOBALS_instance)

