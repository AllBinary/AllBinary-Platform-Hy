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
(defclass BufferedIOUtil []
  (defn [staticmethod] copy [#^ AbFile backupFile #^ AbFile backupFileBak]
    (import java.io.BufferedReader [BufferedReader])
    (import java.io.FileWriter [FileWriter])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.AbFileNativeUtil [AbFileNativeUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv line (. (StringUtil.getInstance) EMPTY_STRING))
    (setv tmpOut (BufferedWriter (FileWriter (AbFileNativeUtil.get backupFileBak))))
    (setv tmpIn (BufferedReader (FileReader (AbFileNativeUtil.get backupFile))))
    (while (tmpIn.ready)
      (setv line (tmpIn.readLine))
      (tmpOut.write line 0 (len line))
      (tmpOut.newLine))
    (tmpOut.flush)
    None))

; from java.io.BufferedReader import BufferedReader
; from java.io.BufferedWriter import BufferedWriter
; from java.io.FileReader import FileReader
; from java.io.FileWriter import FileWriter
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.AbFileNativeUtil import AbFileNativeUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.io.BufferedWriter [BufferedWriter])
(import java.io.FileReader [FileReader])

