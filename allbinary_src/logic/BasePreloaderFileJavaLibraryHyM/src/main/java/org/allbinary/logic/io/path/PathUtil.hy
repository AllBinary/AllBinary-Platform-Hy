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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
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
  (defn getExtensionWithAbFilePath [self #^ AbFilePath abFilePath]
    (return (self.abPathData.getExtension (str abFilePath))))
  (defn getExtensionWithAbPath [self #^ AbPath abPath]
    (return (self.abPathData.getExtension (str abPath))))
  (defn getWithoutExtensionWithAbFilePath [self #^ AbFilePath abFilePath]
    (return (self.getWithoutExtension (str abFilePath))))
  (defn getWithoutExtensionWithAbPath [self #^ AbPath abPath]
    (return (self.getWithoutExtension (str abPath))))
  (defn getWithoutExtension [self #^ str filePath]
    (setv indexOfFileExtensionDelmiter (self.abPathData.getExtensionIndex filePath))
    (setv pathWithoutExtension filePath)
    (when (>= indexOfFileExtensionDelmiter 0)
      (setv pathWithoutExtension (java_substring filePath 0 indexOfFileExtensionDelmiter)))
    (return pathWithoutExtension))
  (defn isValid [self #^ str path]
    (when (self.isValidStart path)
      (when (self.isValidEnd path)
        (return True)))
    (return False))
  (defn isValidStart [self #^ str path]
    (if (or (= (get path 0) self.abPathData.SEPARATORCHAR) (= (get path 0) "."))
      (return True)
      (return False))
    None)
  (defn isValidEnd [self #^ str path]
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv stringValidationUtil (StringValidationUtil.getInstance))
    (when (stringValidationUtil.isEmpty path)
      (return False))
    (if (= (get path (if (and (<= (setx _jw (- (len path) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) self.abPathData.SEPARATORCHAR)
      (return True)
      (return False))
    None)
  (defn adjustStart [self #^ str path]
    (when (not (self.isValidStart path))
      (setv path (+ (if (is-not self.abPathData.SEPARATOR None) self.abPathData.SEPARATOR "null") (if (is-not path None) path "null"))))
    (return path))
  (defn adjustEnd [self #^ str path]
    (when (not (self.isValidEnd path))
      (setv path (+ (if (is-not path None) path "null") (if (is-not self.abPathData.SEPARATOR None) self.abPathData.SEPARATOR "null"))))
    (return path))
  (defn adjust [self #^ str path]
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv stringValidationUtil (StringValidationUtil.getInstance))
    (when (stringValidationUtil.isEmpty path)
      (return self.abPathData.SEPARATOR))
    (when (>= (path.find "\\") 0)
      (setv path (path.replace "\\" self.abPathData.SEPARATORCHAR)))
    (return path))
  (defn removeNameFromPath [self #^ str path]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv endIndex (path.rfind self.abPathData.SEPARATOR))
    (when (< endIndex 0)
      (setv endIndex (path.rfind self.filePathData.SEPARATORCHAR)))
    (when (< endIndex 0)
      (return (AbPath.createAbPath)))
    (if (= (len path) (if (and (<= (setx _jw (+ endIndex 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (return (self.removeNameFromPath (java_substring path 0 (if (and (<= (setx _jw (- endIndex 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))
      (do
        (setv pathWithoutName (java_substring path 0 endIndex))
        (return (AbPath pathWithoutName (. (StringUtil.getInstance) EMPTY_STRING)))))
    None))

; from org.allbinary.logic.io.file.FilePathData import FilePathData
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
(import org.allbinary.logic.io.path.AbPathData [AbPathData])
(defn _PathUtil_instance []
  (return (PathUtil)))

(lazy_static PathUtil "instance" _PathUtil_instance)

