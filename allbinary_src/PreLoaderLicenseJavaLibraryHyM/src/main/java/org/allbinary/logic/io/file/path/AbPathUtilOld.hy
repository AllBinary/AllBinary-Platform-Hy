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
; package org.allbinary.logic.io.file.path
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
;Used to correct user input for paths
(defclass AbPathUtilOld []
  (setv #^ AbPathUtilOld instance None)
  (setv #^ int MIN 4)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.io.file.FilePathData [FilePathData])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.abPathData (AbPathData.getInstance))
    (setv self.filePathData (FilePathData.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return AbPathUtilOld.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getExtension_j1_1 [self #^ AbFilePath abFilePath]
    (import org.allbinary.logic.io.path.AbFilePath [AbFilePath])
    (return ((if (= (. (type self) __name__) "AbPathUtilOld") (getattr self "getExtension_j1_3" self.getExtension) self.getExtension) (str abFilePath))))
  (defn getExtension_j1_2 [self #^ AbPath abPath]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return ((if (= (. (type self) __name__) "AbPathUtilOld") (getattr self "getExtension_j1_3" self.getExtension) self.getExtension) (str abPath))))
  (defn getExtension_j1_3 [self #^ str filePath]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (< (len filePath) AbPathUtilOld.MIN)
      (raise (Exception "Could not be a file path since its less that 4 characters")))
    (setv beginIndex (if (and (<= (setx _jw (- (len filePath) AbPathUtilOld.MIN)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv extension (java_substring filePath (if (and (<= (setx _jw (+ beginIndex 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "FileExtension: " (if (is-not extension None) extension "null")) self "getExtension()"))
    (return extension))
  (defn getExtension [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbFilePath")))))
      (return ((. (get __class__.__dict__ "getExtension_j1_1") (__get__ self __class__)) #* args)))
    (when (and (= (len args) 1) True (or (is (get args 0) None) (isinstance (get args 0) str)))
      (return ((. (get __class__.__dict__ "getExtension_j1_3") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "getExtension_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "getExtension_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getExtension #* args))))
  (defn getWithoutExtension_j1_1 [self #^ AbFilePath abFilePath]
    (import org.allbinary.logic.io.path.AbFilePath [AbFilePath])
    (return ((if (= (. (type self) __name__) "AbPathUtilOld") (getattr self "getWithoutExtension_j1_3" self.getWithoutExtension) self.getWithoutExtension) (str abFilePath))))
  (defn getWithoutExtension_j1_2 [self #^ AbPath abPath]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return ((if (= (. (type self) __name__) "AbPathUtilOld") (getattr self "getWithoutExtension_j1_3" self.getWithoutExtension) self.getWithoutExtension) (str abPath))))
  (defn getWithoutExtension_j1_3 [self #^ str filePath]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (< (len filePath) AbPathUtilOld.MIN)
      (raise (Exception "Could not be a file path since its less that 4 characters")))
    (setv endIndex (if (and (<= (setx _jw (- (len filePath) AbPathUtilOld.MIN)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv pathWithoutExtension (java_substring filePath 0 endIndex))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "FileWithoutExtension: " (if (is-not pathWithoutExtension None) pathWithoutExtension "null")) self "getWithoutExtension()"))
    (return pathWithoutExtension))
  (defn getWithoutExtension [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbFilePath")))))
      (return ((. (get __class__.__dict__ "getWithoutExtension_j1_1") (__get__ self __class__)) #* args)))
    (when (and (= (len args) 1) True (or (is (get args 0) None) (isinstance (get args 0) str)))
      (return ((. (get __class__.__dict__ "getWithoutExtension_j1_3") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "getWithoutExtension_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "getWithoutExtension_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getWithoutExtension #* args))))
  (defn isValid [self #^ str path]
    (when (self.isValidStart path)
      (when (self.isValidEnd path)
        (return True)))
    (return False))
  (defn isValidStart [self #^ str path]
    (if (= (get path 0) self.abPathData.SEPARATORCHAR)
      (return True)
      (return False))
    None)
  (defn isValidEnd [self #^ str path]
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (when (. (StringValidationUtil.getInstance) (isEmpty path))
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
    (when (. (StringValidationUtil.getInstance) (isEmpty path))
      (return self.abPathData.SEPARATOR))
    (when (>= (path.find "\\") 0)
      (setv path (path.replace "\\" self.abPathData.SEPARATORCHAR)))
    (return path))
  (defn getNameFromPath [self #^ str categoryPath]
    (with [(java_monitor self.lockObject)]
      (setv endIndex (categoryPath.rfind self.abPathData.SEPARATOR))
      (when (< endIndex 0)
        (setv endIndex (categoryPath.rfind self.filePathData.SEPARATORCHAR)))
      (when (< endIndex 0)
        (return categoryPath))
      (if (= (len categoryPath) (if (and (<= (setx _jw (+ endIndex 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (do
          (setv categoryName (java_substring categoryPath 0 endIndex))
          (return (self.getNameFromPath categoryName)))
        (do
          (setv categoryName (java_substring categoryPath (if (and (<= (setx _jw (+ endIndex 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
          (return categoryName))))
    None)
  (defn removeNameFromPath [self #^ str categoryPath]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (with [(java_monitor self.lockObject)]
      (setv endIndex (categoryPath.rfind self.abPathData.SEPARATOR))
      (when (< endIndex 0)
        (setv endIndex (categoryPath.rfind self.filePathData.SEPARATORCHAR)))
      (when (< endIndex 0)
        (return (AbPath.createAbPath)))
      (if (= (len categoryPath) (if (and (<= (setx _jw (+ endIndex 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (return (self.removeNameFromPath (java_substring categoryPath 0 (if (and (<= (setx _jw (- endIndex 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))
        (do
          (setv categoryName (java_substring categoryPath 0 endIndex))
          (return (AbPath categoryName (. (StringUtil.getInstance) EMPTY_STRING))))))
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.file.FilePathData import FilePathData
; from org.allbinary.logic.io.path.AbFilePath import AbFilePath
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from org.allbinary.thread.SynchObject import SynchObject
(defn _AbPathUtilOld_instance []
  (return (AbPathUtilOld)))

(lazy_static AbPathUtilOld "instance" _AbPathUtilOld_instance)

