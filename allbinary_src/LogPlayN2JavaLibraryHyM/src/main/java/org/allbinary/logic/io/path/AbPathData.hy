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
  (defn getExtensionIndex [self #^ str filePath]
    (setv indexOfFileExtensionDelmiter (filePath.rfind self.EXTENSION_SEP))
    (setv indexOfLatDelimiter (filePath.rfind self.SEPARATORCHAR))
    (when (< indexOfFileExtensionDelmiter 0)
      (return (- 1)))
    (when (< indexOfFileExtensionDelmiter indexOfLatDelimiter)
      (return (- 1)))
    (return indexOfFileExtensionDelmiter))
  (defn getExtensionWithDot [self #^ str filePath]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv indexOfFileExtensionDelmiter (self.getExtensionIndex filePath))
    (setv extension (. (StringUtil.getInstance) EMPTY_STRING))
    (when (>= indexOfFileExtensionDelmiter 0)
      (setv extension (java_substring filePath indexOfFileExtensionDelmiter)))
    (return extension))
  (defn getExtension [self #^ str filePath]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv indexOfFileExtensionDelmiter (self.getExtensionIndex filePath))
    (setv extension (. (StringUtil.getInstance) EMPTY_STRING))
    (when (>= indexOfFileExtensionDelmiter 0)
      (setv extension (java_substring filePath (if (and (<= (setx _jw (+ indexOfFileExtensionDelmiter 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))
    (return extension))
  (defn getNameFromPath [self #^ str path]
    (import org.allbinary.logic.io.file.FilePathData [FilePathData])
    (setv endIndex (path.rfind self.SEPARATORCHAR))
    (when (< endIndex 0)
      (setv endIndex (path.rfind (. (FilePathData.getInstance) SEPARATORCHAR))))
    (when (< endIndex 0)
      (return path))
    (if (= (len path) (if (and (<= (setx _jw (+ endIndex 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (do
        (setv categoryName (java_substring path 0 endIndex))
        (return (self.getNameFromPath categoryName)))
      (do
        (setv categoryName (java_substring path (if (and (<= (setx _jw (+ endIndex 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
        (return categoryName)))
    None)
  (defn removeNameFromPath [self #^ str path]
    (import org.allbinary.logic.io.file.FilePathData [FilePathData])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv endIndex (path.rfind self.SEPARATORCHAR))
    (when (< endIndex 0)
      (setv endIndex (path.rfind (. (FilePathData.getInstance) SEPARATORCHAR))))
    (when (< endIndex 0)
      (return (. (StringUtil.getInstance) EMPTY_STRING)))
    (if (= (len path) (if (and (<= (setx _jw (+ endIndex 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (return (self.removeNameFromPath (java_substring path 0 (if (and (<= (setx _jw (- endIndex 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))
      (do
        (setv pathWithoutName (java_substring path 0 endIndex))
        (return pathWithoutName)))
    None))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.logic.io.file.FilePathData import FilePathData
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps
(defn _AbPathData_instance []
  (return (AbPathData)))

(lazy_static AbPathData "instance" _AbPathData_instance)

