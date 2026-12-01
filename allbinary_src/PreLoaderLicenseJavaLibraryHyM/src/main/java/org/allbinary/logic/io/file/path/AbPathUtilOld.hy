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
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.abPathData (AbPathData.getInstance))
    (setv self.filePathData (FilePathData.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return AbPathUtilOld.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getExtension_j1_1 [self abFilePath]
    (import org.allbinary.logic.io.path.AbFilePath [AbFilePath])
    (return (self.getExtension (str abFilePath))))
  (defn getExtension_j1_2 [self abPath]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return (self.getExtension (str abPath))))
  (defn getExtension_j1_3 [self filePath]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (< (len filePath) AbPathUtilOld.MIN)
      (raise (Exception "Could not be a file path since its less that 4 characters")))
    (setv beginIndex (- (len filePath) AbPathUtilOld.MIN))
    (setv extension (cut filePath (+ beginIndex 1) None None))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "FileExtension: " extension) self "getExtension()"))
    (return extension))
  (defn getExtension [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbFilePath")))))
      (return ((. (get __class__.__dict__ "getExtension_j1_1") (__get__ self __class__)) #* args)))
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbPath")))))
      (return ((. (get __class__.__dict__ "getExtension_j1_2") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "getExtension_j1_3") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "getExtension_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getExtension #* args))))
  (defn getWithoutExtension_j1_1 [self abFilePath]
    (import org.allbinary.logic.io.path.AbFilePath [AbFilePath])
    (return (self.getWithoutExtension (str abFilePath))))
  (defn getWithoutExtension_j1_2 [self abPath]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return (self.getWithoutExtension (str abPath))))
  (defn getWithoutExtension_j1_3 [self filePath]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (< (len filePath) AbPathUtilOld.MIN)
      (raise (Exception "Could not be a file path since its less that 4 characters")))
    (setv endIndex (- (len filePath) AbPathUtilOld.MIN))
    (setv pathWithoutExtension (cut filePath 0 endIndex None))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "FileWithoutExtension: " pathWithoutExtension) self "getWithoutExtension()"))
    (return pathWithoutExtension))
  (defn getWithoutExtension [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbFilePath")))))
      (return ((. (get __class__.__dict__ "getWithoutExtension_j1_1") (__get__ self __class__)) #* args)))
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbPath")))))
      (return ((. (get __class__.__dict__ "getWithoutExtension_j1_2") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "getWithoutExtension_j1_3") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "getWithoutExtension_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getWithoutExtension #* args))))
  (defn isValid [self path]
    (when (self.isValidStart path)
      (when (self.isValidEnd path)
        (return True)))
    (return False))
  (defn isValidStart [self path]
    (if (= (get path 0) self.abPathData.SEPARATORCHAR)
      (return True)
      (return False))
    None)
  (defn isValidEnd [self path]
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (when (. (StringValidationUtil.getInstance) (isEmpty path))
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
    (when (. (StringValidationUtil.getInstance) (isEmpty path))
      (return self.abPathData.SEPARATOR))
    (when (>= (path.find "\\") 0)
      (setv path (path.replace "\\" self.abPathData.SEPARATORCHAR)))
    (return path))
  (defn getNameFromPath [self categoryPath]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_getNameFromPath_unlocked") (__get__ self __class__)) categoryPath)))
    None)
  (defn _getNameFromPath_unlocked [self categoryPath]
    (setv endIndex (categoryPath.rfind self.abPathData.SEPARATOR))
    (when (< endIndex 0)
      (setv endIndex (categoryPath.rfind self.filePathData.SEPARATORCHAR)))
    (when (< endIndex 0)
      (return categoryPath))
    (if (= (len categoryPath) (+ endIndex 1))
      (do
        (setv categoryName (cut categoryPath 0 endIndex None))
        (return (self.getNameFromPath categoryName)))
      (do
        (setv categoryName (cut categoryPath (+ endIndex 1) None None))
        (return categoryName)))
    None)
  (defn removeNameFromPath [self categoryPath]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_removeNameFromPath_unlocked") (__get__ self __class__)) categoryPath)))
    None)
  (defn _removeNameFromPath_unlocked [self categoryPath]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv endIndex (categoryPath.rfind self.abPathData.SEPARATOR))
    (when (< endIndex 0)
      (setv endIndex (categoryPath.rfind self.filePathData.SEPARATORCHAR)))
    (when (< endIndex 0)
      (return (AbPath.createAbPath)))
    (if (= (len categoryPath) (+ endIndex 1))
      (return (self.removeNameFromPath (cut categoryPath 0 (- endIndex 1) None)))
      (do
        (setv categoryName (cut categoryPath 0 endIndex None))
        (return (AbPath categoryName (. (StringUtil.getInstance) EMPTY_STRING)))))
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
(defn _AbPathUtilOld_instance []
  (return (AbPathUtilOld)))

(lazy_static AbPathUtilOld "instance" _AbPathUtilOld_instance)

