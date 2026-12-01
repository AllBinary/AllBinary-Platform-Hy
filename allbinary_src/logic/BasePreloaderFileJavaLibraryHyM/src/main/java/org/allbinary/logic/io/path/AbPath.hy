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
(import java.lang.JavaRuntimeStatic [java_predicate])
(defclass AbPath []
  (setv #^ str NETWORK_SEP ":/")
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv self.commonSeps (CommonSeps.getInstance))
    (setv self.abPathData (AbPathData.getInstance))
    (setv self.abPathUtil (PathUtil.getInstance))
    (setv self.EMPTY_STRING (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.schema self.EMPTY_STRING)
    (setv self.path self.EMPTY_STRING)
    (setv self.nameP self.EMPTY_STRING)
    (setv self.hasSchemaP False)
    (setv self.numberOfSeps 0)
    None)
  (defn [staticmethod] createAbPath []
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (try
      (setv EMPTY_STRING (. (StringUtil.getInstance) EMPTY_STRING))
      (return (AbPath EMPTY_STRING EMPTY_STRING))
      (except [ex Exception]
        (raise (RuntimeError))))
    None)
  (defn __init__ [self aPath name]
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (__class__._init_fields self)
    (setv stringValidationUtil (StringValidationUtil.getInstance))
    (if (not (stringValidationUtil.isEmpty aPath))
      (do
        (setv self.schema (self.getSchema aPath))
        (setv self.nameP name)
        (setv self.path (self.abPathUtil.adjustEnd (self.abPathUtil.adjust (self.getPathFromPath aPath)))))
      (do
        (self.init)
        (when (not (stringValidationUtil.isEmpty name))
          (setv self.nameP name))))
    None)
  (defn init [self]
    (setv self.schema self.EMPTY_STRING)
    (self.setPath self.abPathData.SEPARATOR)
    (setv self.nameP self.EMPTY_STRING)
    None)
  (defn getSchema [self aPath]
    (setv beginIndex (aPath.find self.commonSeps.COLON))
    (when (>= beginIndex 0)
      (setv self.hasSchemaP True)
      (return (cut aPath 0 beginIndex None)))
    (setv self.hasSchemaP False)
    (return self.EMPTY_STRING))
  (defn hasSchema [self]
    (return self.hasSchemaP))
  (defn getPathFromPath [self aPath]
    (import org.allbinary.logic.io.file.FilePathData [FilePathData])
    (setv filePathData (FilePathData.getInstance))
    (setv tempPath aPath)
    (if (not (java_predicate self "hasSchema"))
      (setv tempPath (self.abPathUtil.adjustStart tempPath))
      (do
        (setv beginIndex (tempPath.find self.commonSeps.COLON))
        (when (>= beginIndex 0)
          (+= beginIndex 1)
          (while (or (= (get tempPath beginIndex) self.abPathData.SEPARATORCHAR) (= (get tempPath beginIndex) filePathData.SEPARATORCHAR))
            (+= beginIndex 1)
            (+= self.numberOfSeps 1)
            (when (> self.numberOfSeps 2)
              (raise (Exception "Should Not Have More Than Two Seps"))))
          (setv tempPath (cut tempPath beginIndex (len tempPath) None)))))
    (return tempPath))
  (defn setName [self name]
    (setv self.nameP name)
    None)
  (defn getName [self]
    (return self.nameP))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (when (java_predicate self "hasSchema")
      (stringBuffer.append self.schema)
      (stringBuffer.append AbPath.NETWORK_SEP))
    (stringBuffer.append (self.getPath))
    (stringBuffer.append self.nameP)
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn toFileSystemString [self]
    (import org.allbinary.logic.io.file.FilePathData [FilePathData])
    (import org.allbinary.logic.io.file.FilePathUtil [FilePathUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (if (java_predicate self "hasSchema")
      (do
        (setv filePathData (FilePathData.getInstance))
        (setv stringBuffer (StringMaker))
        (stringBuffer.append self.schema)
        (stringBuffer.append self.commonSeps.COLON)
        (stringBuffer.append filePathData.PATH_START)
        (stringBuffer.append (FilePathUtil.adjust (self.getPath)))
        (stringBuffer.append self.nameP)
        (return (str stringBuffer)))
      (return (+ (str (FilePathUtil.adjust (self.getPath))) self.nameP)))
    None)
  (defn getPath [self]
    (return self.path))
  (defn setPath [self path]
    (setv self.path path)
    None))

; from org.allbinary.logic.io.file.FilePathData import FilePathData
; from org.allbinary.logic.io.file.FilePathUtil import FilePathUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.string.CommonSeps import CommonSeps
(import org.allbinary.logic.io.path.AbPathData [AbPathData])
(import org.allbinary.logic.io.path.PathUtil [PathUtil])

