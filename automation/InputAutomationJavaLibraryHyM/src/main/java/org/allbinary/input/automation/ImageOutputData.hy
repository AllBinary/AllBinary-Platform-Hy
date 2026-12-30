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
; package org.allbinary.input.automation
(import __future__ [annotations])
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import os)
(import platform)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageOutputData []
  (setv #^ str SAVE_PATH None)
  (defn __init__ [self]
    None))

; from org.allbinary.logic.io.file.FilePathData import FilePathData
; from org.allbinary.logic.string.StringMaker import StringMaker
(defn _ImageOutputData_SAVE_PATH []
  (import org.allbinary.logic.io.file.FilePathData [FilePathData])
  (import org.allbinary.logic.string.StringMaker [StringMaker])
  (return (str (. (StringMaker) (append (System.getProperty "user.dir")) (appendchar (. (FilePathData.getInstance) SEPARATORCHAR)) (append "saves") (appendchar (. (FilePathData.getInstance) SEPARATORCHAR))))))

(lazy_static ImageOutputData "SAVE_PATH" _ImageOutputData_SAVE_PATH)

