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
(defclass FileWrapperUtil []
  (defn [staticmethod] wrapFiles [#^ (get list object) files]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import java.io.File [File])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (try
      (setv abFileArray (* [None] (len files)))
      (for [index (range (if (and (<= (setx _jw (- (len files) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
        (setv (get abFileArray index) (AbFile (get files index))))
      (return abFileArray)
      (except [e Exception]
        (PreLogUtil.putSE "Exception Wrapping Files" "FileWrapperUtil" "wrapFiles" e)
        (return (* [None] 0))))
    None)
  (defn [staticmethod] wrapFile [#^ File file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import java.io.File [File])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (try
      (return (AbFile file))
      (except [e Exception]
        (PreLogUtil.putSE "Exception Wrapping File" "FileWrapperUtil" "wrapFile" e)
        (return AbFile.NULL_FILE)))
    None))

; from java.io.File import File
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil

