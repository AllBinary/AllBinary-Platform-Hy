; 
; AllBinary Open License Version 1 
; Copyright (c) 2002 AllBinary 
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
; package org.allbinary.logic.io.file.directory
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_bases])
; from java.io.FileFilter import FileFilter
(import org.allbinary.logic.util.visitor.VisitorInterface [VisitorInterface])
(defclass DirectoryFileVisitor [#* (java_bases VisitorInterface FileFilter)]
  (defn __init__ [self]
    None)
  (defn accept [self arg0]
    (import java.io.File [File])
    (return (self.visit arg0)))
  (defn visit [self anyType]
    (import java.io.File [File])
    (setv file anyType)
    (setv index 1)
    (setv aFile (file.getParentFile))
    (while (is-not (setx aFile (aFile.getParentFile)) None)
      (+= index 1))
    (when (and (java_predicate file "isDirectory") (< index 5))
      (return True))
    (return False)))

; from java.io.File import File

