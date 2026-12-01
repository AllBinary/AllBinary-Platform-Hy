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
(defclass PathUtil []
  (setv #^ PathUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.io.file.FilePathData [FilePathData])
    (setv self.abPathData (AbPathData.getInstance))
    (setv self.filePathData (FilePathData.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return PathUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getExtensionWithAbFilePath [self abFilePath]
    (return (self.abPathData.getExtension (str abFilePath))))
  (defn getExtensionWithAbPath [self abPath]
    (return (self.abPathData.getExtension (str abPath))))
  (defn getWithoutExtensionWithAbFilePath [self abFilePath]
    (return (self.getWithoutExtension (str abFilePath))))
  (defn getWithoutExtensionWithAbPath [self abPath]
    (return (self.getWithoutExtension (str abPath))))
  (defn getWithoutExtension [self filePath]
    (setv indexOfFileExtensionDelmiter (self.abPathData.getExtensionIndex filePath))
    (setv pathWithoutExtension filePath)
    (when (>= indexOfFileExtensionDelmiter 0)
      (setv pathWithoutExtension (cut filePath 0 indexOfFileExtensionDelmiter None)))
    (return pathWithoutExtension))
  (defn isValid [self path]
    (when (self.isValidStart path)
      (when (self.isValidEnd path)
        (return True)))
    (return False))
  (defn isValidStart [self path]
    (if (or (= (get path 0) self.abPathData.SEPARATORCHAR) (= (get path 0) "."))
      (return True)
      (return False))
    None)
  (defn isValidEnd [self path]
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv stringValidationUtil (StringValidationUtil.getInstance))
    (when (stringValidationUtil.isEmpty path)
      (return False))
    (if (= (get path (- (len path) 1)) self.abPathData.SEPARATORCHAR)
      (return True)
      (return False))
    None)
  (defn adjustStart [self path]
    (when (not (self.isValidStart path))
      (setv path (+ (str self.abPathData.SEPARATOR) path)))
    (return path))
  (defn adjustEnd [self path]
    (when (not (self.isValidEnd path))
      (setv path (+ path (str self.abPathData.SEPARATOR))))
    (return path))
  (defn adjust [self path]
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv stringValidationUtil (StringValidationUtil.getInstance))
    (when (stringValidationUtil.isEmpty path)
      (return self.abPathData.SEPARATOR))
    (when (>= (path.find "\\") 0)
      (setv path (path.replace "\\" self.abPathData.SEPARATORCHAR)))
    (return path))
  (defn removeNameFromPath [self path]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv endIndex (path.rfind self.abPathData.SEPARATOR))
    (when (< endIndex 0)
      (setv endIndex (path.rfind self.filePathData.SEPARATORCHAR)))
    (when (< endIndex 0)
      (return (AbPath.createAbPath)))
    (if (= (len path) (+ endIndex 1))
      (return (self.removeNameFromPath (cut path 0 (- endIndex 1) None)))
      (do
        (setv pathWithoutName (cut path 0 endIndex None))
        (return (AbPath pathWithoutName (. (StringUtil.getInstance) EMPTY_STRING)))))
    None))

; from org.allbinary.logic.io.file.FilePathData import FilePathData
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
(import org.allbinary.logic.io.path.AbPathData [AbPathData])
(defn _PathUtil_instance []
  (return (PathUtil)))

(lazy_static PathUtil "instance" _PathUtil_instance)

