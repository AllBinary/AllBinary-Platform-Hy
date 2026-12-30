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
; package org.allbinary.logic.io.file
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import os)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FilePathData []
  (setv #^ FilePathData instance None)
  (defn _init_fields [self]
    (import java.io.File [File])
    (setv self.SEPARATORCHAR os.sep)
    (setv self.PATH_START os.sep)
    None)
  (defn [staticmethod] getInstance []
    (return FilePathData.instance))
  (defn __init__ [self]
    (import java.io.File [File])
    (__class__._init_fields self)
    (when (= os.sep "\\")
      (setv self.PATH_START (+ os.sep os.sep)))
    None))

; from java.io.File import File
(defn _FilePathData_instance []
  (return (FilePathData)))

(lazy_static FilePathData "instance" _FilePathData_instance)

