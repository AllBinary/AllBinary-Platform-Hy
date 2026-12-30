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
(defclass PATH_GLOBALS []
  (setv #^ PATH_GLOBALS instance None)
  (defn _init_fields [self]
    (when (not-in "DATA_PATH" (vars self))
      (setv self.DATA_PATH None))
    (when (not-in "INIT_PATH" (vars self))
      (setv self.INIT_PATH None))
    (when (not-in "VIEWS_PATH" (vars self))
      (setv self.VIEWS_PATH None))
    (when (not-in "LOG_PATH" (vars self))
      (setv self.LOG_PATH None))
    (when (not-in "BACKUP_PATH" (vars self))
      (setv self.BACKUP_PATH None))
    None)
  (defn [staticmethod] getInstance []
    (return PATH_GLOBALS.instance))
  (defn __init__ [self]
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (__class__._init_fields self)
    (setv stringBuffer (StringMaker))
    (setv abPathData (AbPathData.getInstance))
    (stringBuffer.append "data")
    (stringBuffer.append abPathData.SEPARATOR)
    (setv self.DATA_PATH (str stringBuffer))
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append self.DATA_PATH)
    (stringBuffer.append (. (CommonStrings.getInstance) INIT))
    (stringBuffer.append abPathData.SEPARATOR)
    (setv self.INIT_PATH (str stringBuffer))
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append self.DATA_PATH)
    (stringBuffer.append "log")
    (stringBuffer.append abPathData.SEPARATOR)
    (setv self.LOG_PATH (str stringBuffer))
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append self.DATA_PATH)
    (stringBuffer.append "backup")
    (stringBuffer.append abPathData.SEPARATOR)
    (setv self.BACKUP_PATH (str stringBuffer))
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append self.INIT_PATH)
    (stringBuffer.append "views")
    (stringBuffer.append abPathData.SEPARATOR)
    (setv self.VIEWS_PATH (str stringBuffer))
    None))

; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _PATH_GLOBALS_instance []
  (return (PATH_GLOBALS)))

(lazy_static PATH_GLOBALS "instance" _PATH_GLOBALS_instance)

