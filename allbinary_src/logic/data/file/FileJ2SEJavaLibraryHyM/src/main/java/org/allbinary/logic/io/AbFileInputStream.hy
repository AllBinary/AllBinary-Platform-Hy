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
(import java.io.FileInputStream [FileInputStream])
(defclass [java_inherited_overloads] AbFileInputStream [FileInputStream]
  (defn __init__ [self name]
    (import java.io.FileNotFoundException [FileNotFoundException])
    (. (super) (__init__ name))
    None)
  (defn [staticmethod] createFromAbFile [file]
    (import java.io.FileNotFoundException [FileNotFoundException])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.AbFileNativeUtil [AbFileNativeUtil])
    (return (AbFileInputStream (. (AbFileNativeUtil.get file) (getPath)))))
  (defn [staticmethod] createFromFile [file]
    (import java.io.File [File])
    (import java.io.FileNotFoundException [FileNotFoundException])
    (return (AbFileInputStream (file.getPath)))))

; from java.io.File import File
; from java.io.FileNotFoundException import FileNotFoundException
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.AbFileNativeUtil import AbFileNativeUtil

