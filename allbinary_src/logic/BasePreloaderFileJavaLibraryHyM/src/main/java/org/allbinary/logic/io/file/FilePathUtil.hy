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
;Used to correct user input for paths
(defclass FilePathUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] adjust [#^ str path]
    (import org.allbinary.logic.io.file.FilePathData [FilePathData])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv abPathData (AbPathData.getInstance))
    (setv stringValidationUtil (StringValidationUtil.getInstance))
    (setv filePathData (FilePathData.getInstance))
    (when (stringValidationUtil.isEmpty path)
      (return filePathData.PATH_START))
    (setv path (path.replace abPathData.SEPARATORCHAR filePathData.SEPARATORCHAR))
    (return path)))

; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil

