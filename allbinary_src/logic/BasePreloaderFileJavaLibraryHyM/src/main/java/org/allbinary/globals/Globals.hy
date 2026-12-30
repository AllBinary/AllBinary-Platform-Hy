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
(import java.lang.ClassLoader [ClassLoader])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass Globals []
  (setv #^ Globals instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return Globals.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn init [self #^ ClassLoader classLoader #^ str pathString]
    (import org.allbinary.globals.AppUrlGlobals [AppUrlGlobals])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.system.loader.WebappClassLoaderInfo [WebappClassLoaderInfo])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (setv appUrlGlobals (AppUrlGlobals))
    (appUrlGlobals.setWebappPath pathString)
    (URLGLOBALS.init appUrlGlobals)
    (WebappClassLoaderInfo.setLoader classLoader)
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "Setting Up AllBinary System Configuration Args: ")
    (stringBuffer.append pathString)
    (stringBuffer.append " ClassLoader: ")
    (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type classLoader))))
    (self.logUtil.putF (str stringBuffer) self commonStrings.INIT)
    (setv stringValidationUtil (StringValidationUtil.getInstance))
    (when (stringValidationUtil.isEmpty pathString)
      (stringBuffer.delete 0 (stringBuffer.length))
      (stringBuffer.append "No Path Provided. Using Process Path: ")
      (stringBuffer.append pathString)
      (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
      (stringBuffer.append (. (CommonSeps.getInstance) EQUALS))
      (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
      (stringBuffer.append (URLGLOBALS.getWebappPath))
      (self.logUtil.putF (str stringBuffer) self commonStrings.INIT))
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append "Webapp Path Set To: ")
    (stringBuffer.append (URLGLOBALS.getWebappPath))
    (self.logUtil.putF (str stringBuffer) self commonStrings.INIT)
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.system.loader.WebappClassLoaderInfo import WebappClassLoaderInfo
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _Globals_instance []
  (return (Globals)))

(lazy_static Globals "instance" _Globals_instance)

