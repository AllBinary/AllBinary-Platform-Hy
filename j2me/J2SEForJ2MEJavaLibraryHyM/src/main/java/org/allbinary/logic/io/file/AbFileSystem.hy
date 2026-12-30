; 
; AllBinary Open License Version 1 
; Copyright (c) 2026 AllBinary 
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
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
;J2SEForJ2ME
(defclass AbFileSystem []
  (setv #^ AbFileSystem instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return AbFileSystem.instance))
  (defn isDirectoryOrFile [self #^ str path]
    (import java.io.File [File])
    (setv file (File path))
    (return (or (java_predicate file "isDirectory") (java_predicate file "isFile"))))
  (defn isDirectory [self #^ str path]
    (import java.io.File [File])
    (return (java_predicate (File path) "isDirectory")))
  (defn getFilesAsStringArrayForPath [self #^ str currentDirPath]
    (import java.io.File [File])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv file (File currentDirPath))
    (if (file.exists)
      (return (file.list_))
      (return (. (StringUtil.getInstance) (getArrayInstance))))
    None)
  (defn readAsString_j1 [self #^ str fileName]
    (setv bytes (* [0] 1000000))
    (return (self.readAsString fileName bytes)))
  (defn readAsString_j2 [self #^ str fileName #^ (get list int) bytes]
    (import java.io.FileInputStream [FileInputStream])
    (import java.io.InputStream [InputStream])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv closeable (. (NullUtil.getInstance) NULL_OBJECT))
    (try
      (setv idFile (FileInputStream fileName))
      (setv closeable idFile)
      (setv size (idFile.read bytes))
      (when (> size 0)
        (return (java_new_string bytes 0 size)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "readAsString" e))
      (finally
        (self.close closeable)))
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn readAsString [self #* args]
    (setv implementation (__class__.__dict__.get (+ "readAsString_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (readAsString #* args))))
  (defn close [self #^ object closeable]
    (import java.io.InputStream [InputStream])
    (try
      (when (is-not closeable None)
        (setv inputStream closeable)
        (inputStream.close))
      (return True)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.CLOSE e)
        (return False)))
    None)
  (defn [staticmethod] main [#^ (get list str) args]
    (setv isDirectory (. (AbFileSystem.getInstance) (isDirectory "c:")))
    (print (+ "isDirectory: " (java_str isDirectory)))
    None))

; from java.io.File import File
; from java.io.FileInputStream import FileInputStream
; from java.io.InputStream import InputStream
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _AbFileSystem_instance []
  (return (AbFileSystem)))

(lazy_static AbFileSystem "instance" _AbFileSystem_instance)

