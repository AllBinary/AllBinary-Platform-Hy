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
; package org.allbinary.logic.communication.log
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass LogData []
  (defn _init_fields [self]
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (setv self.MAX 5000000)
    (setv self.extension "log")
    (setv self.backupFileExt (+ (java_str (. (AbPathData.getInstance) EXTENSION_SEP)) "bak" (java_str (. (AbPathData.getInstance) EXTENSION_SEP)) "txt"))
    (setv self.ALLBINARY "allbinary")
    (setv self.NAME "LOG_NAME")
    (setv self.DESCRIPTION "LOG_DESCRIPTION")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

; from org.allbinary.logic.io.path.AbPathData import AbPathData

