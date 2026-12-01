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
;Used to correct user input for paths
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
    None)
  (defn getExtensionIndex [self filePath]
    (setv indexOfFileExtensionDelmiter (filePath.rfind self.EXTENSION_SEP))
    (setv indexOfLatDelimiter (filePath.rfind self.SEPARATORCHAR))
    (when (< indexOfFileExtensionDelmiter 0)
      (return (- 1)))
    (when (< indexOfFileExtensionDelmiter indexOfLatDelimiter)
      (return (- 1)))
    (return indexOfFileExtensionDelmiter))
  (defn getExtensionWithDot [self filePath]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv indexOfFileExtensionDelmiter (self.getExtensionIndex filePath))
    (setv extension (. (StringUtil.getInstance) EMPTY_STRING))
    (when (>= indexOfFileExtensionDelmiter 0)
      (setv extension (cut filePath indexOfFileExtensionDelmiter None None)))
    (return extension))
  (defn getExtension [self filePath]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv indexOfFileExtensionDelmiter (self.getExtensionIndex filePath))
    (setv extension (. (StringUtil.getInstance) EMPTY_STRING))
    (when (>= indexOfFileExtensionDelmiter 0)
      (setv extension (cut filePath (+ indexOfFileExtensionDelmiter 1) None None)))
    (return extension))
  (defn getNameFromPath [self path]
    (import org.allbinary.logic.io.file.FilePathData [FilePathData])
    (setv endIndex (path.rfind self.SEPARATORCHAR))
    (when (< endIndex 0)
      (setv endIndex (path.rfind (. (FilePathData.getInstance) SEPARATORCHAR))))
    (when (< endIndex 0)
      (return path))
    (if (= (len path) (+ endIndex 1))
      (do
        (setv categoryName (cut path 0 endIndex None))
        (return (self.getNameFromPath categoryName)))
      (do
        (setv categoryName (cut path (+ endIndex 1) None None))
        (return categoryName)))
    None)
  (defn removeNameFromPath [self path]
    (import org.allbinary.logic.io.file.FilePathData [FilePathData])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv endIndex (path.rfind self.SEPARATORCHAR))
    (when (< endIndex 0)
      (setv endIndex (path.rfind (. (FilePathData.getInstance) SEPARATORCHAR))))
    (when (< endIndex 0)
      (return (. (StringUtil.getInstance) EMPTY_STRING)))
    (if (= (len path) (+ endIndex 1))
      (return (self.removeNameFromPath (cut path 0 (- endIndex 1) None)))
      (do
        (setv pathWithoutName (cut path 0 endIndex None))
        (return pathWithoutName)))
    None))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.logic.io.file.FilePathData import FilePathData
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps
(defn _AbPathData_instance []
  (return (AbPathData)))

(lazy_static AbPathData "instance" _AbPathData_instance)

