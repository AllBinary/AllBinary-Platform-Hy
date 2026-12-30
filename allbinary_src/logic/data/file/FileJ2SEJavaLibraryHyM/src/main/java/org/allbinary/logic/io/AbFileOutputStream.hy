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
; package org.allbinary.logic.io
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.io.FileOutputStream [FileOutputStream])
(defclass [java_inherited_overloads] AbFileOutputStream [FileOutputStream]
  (defn [staticmethod] createFromAbFile [#^ AbFile file]
    (import java.io.FileNotFoundException [FileNotFoundException])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (return (AbFileOutputStream (file.getPath) False)))
  (defn [staticmethod] createFromAbFileAppend [#^ AbFile file #^ bool append]
    (import java.io.FileNotFoundException [FileNotFoundException])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (return (AbFileOutputStream (file.getPath) append)))
  (defn [staticmethod] createFromFilePath [#^ str name]
    (import java.io.FileNotFoundException [FileNotFoundException])
    (return (AbFileOutputStream name False)))
  (defn [staticmethod] createFromFilePathAppend [#^ str name #^ bool append]
    (import java.io.FileNotFoundException [FileNotFoundException])
    (return (AbFileOutputStream name append)))
  (defn __init__ [self #^ str name #^ bool append]
    (import java.io.FileNotFoundException [FileNotFoundException])
    (. (super) (__init__ name append))
    None))

; from java.io.FileNotFoundException import FileNotFoundException
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.AbFileNativeUtil import AbFileNativeUtil

