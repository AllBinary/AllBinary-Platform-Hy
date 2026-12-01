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
; package org.allbinary.logic.io.path
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AbPathData []
  (setv #^ AbPathData instance None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv self.EXTENSION_SEP (. (CommonSeps.getInstance) PERIOD))
    (setv self.SEPARATORCHAR "/")
    (setv self.SEPARATOR (. (CommonSeps.getInstance) FORWARD_SLASH))
    None)
  (defn [staticmethod] getInstance []
    (return AbPathData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

; from org.allbinary.logic.io.file.FilePathData import FilePathData
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps
(defn _AbPathData_instance []
  (return (AbPathData)))

(lazy_static AbPathData "instance" _AbPathData_instance)

