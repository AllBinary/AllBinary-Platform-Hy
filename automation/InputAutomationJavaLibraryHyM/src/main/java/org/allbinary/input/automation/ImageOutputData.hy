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

