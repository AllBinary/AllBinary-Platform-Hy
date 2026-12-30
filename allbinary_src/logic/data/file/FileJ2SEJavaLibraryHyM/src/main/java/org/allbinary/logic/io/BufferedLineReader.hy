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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass BufferedLineReader []
  (defn _init_fields [self]
    (when (not-in "tmpIn" (vars self))
      (setv self.tmpIn None))
    None)
  (defn __init__ [self #^ AbFile file]
    (import java.io.BufferedReader [BufferedReader])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.AbFileNativeUtil [AbFileNativeUtil])
    (__class__._init_fields self)
    (setv self.tmpIn (BufferedReader (FileReader (AbFileNativeUtil.get file))))
    None)
  (defn readUpToLines [self #^ long readAheadIndex]
    None)
  (defn readLine [self]
    (return (self.tmpIn.readLine)))
  (defn ready [self]
    (return (self.tmpIn.ready)))
  (defn getSize [self]
    (return 0))
  (defn getCurrent [self]
    (return 0)))

; from java.io.BufferedReader import BufferedReader
; from java.io.FileReader import FileReader
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.AbFileNativeUtil import AbFileNativeUtil
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.io.FileReader [FileReader])

