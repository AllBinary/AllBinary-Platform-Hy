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
(defclass FileWrapperUtil []
  (defn [staticmethod] wrapFiles [files]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import java.io.File [File])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (try
      (setv abFileArray (* [None] (len files)))
      (for [index (range (- (len files) 1) (- 0 1) (- 1))]
        (setv (get abFileArray index) (AbFile (get files index))))
      (return abFileArray)
      (except [e Exception]
        (PreLogUtil.putSE "Exception Wrapping Files" "FileWrapperUtil" "wrapFiles" e)
        (return (* [None] 0))))
    None)
  (defn [staticmethod] wrapFile [file]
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

