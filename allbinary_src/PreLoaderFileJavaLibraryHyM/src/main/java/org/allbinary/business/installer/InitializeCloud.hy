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
; package org.allbinary.business.installer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass InitializeCloud []
  (setv #^ str CLOUD "cloud/")
  (setv #^ str CLOUD_UPDATE "cloudupdate/")
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn initialize [self #^ str cloud #^ bool overwriteNewer #^ bool overwriteAll #^ int current #^ int total]
    (import org.allbinary.globals.PATH_GLOBALS [PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.io.AbIOSystem [AbIOSystem])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.FileUtil [FileUtil])
    (import org.allbinary.logic.io.file.directory.Directory [Directory])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (when (. (AbIOSystem.getInstance) (isType "com.vobject.appengine.java.io"))
        (setv stringBuffer (StringMaker))
        (stringBuffer.append (URLGLOBALS.getWebappPath))
        (stringBuffer.append cloud)
        (stringBuffer.append (. (PATH_GLOBALS.getInstance) DATA_PATH))
        (setv path (AbPath (str stringBuffer) (. (StringUtil.getInstance) EMPTY_STRING)))
        (stringBuffer.delete 0 (stringBuffer.length))
        (stringBuffer.append (URLGLOBALS.getWebappPath))
        (setv realPath (AbPath (str stringBuffer) (. (StringUtil.getInstance) EMPTY_STRING)))
        (setv file (AbFile.createAbFileFromAbPath path))
        (setv fileBasicArrayList (. (Directory.getInstance) (search file True)))
        (setv size (fileBasicArrayList.size))
        (stringBuffer.delete 0 (stringBuffer.length))
        (stringBuffer.append "Searched: ")
        (stringBuffer.append (path.toFileSystemString))
        (stringBuffer.append " BasicArrayList: ")
        (stringBuffer.appendint size)
        (setv portion (if (and (<= (setx _jw (+ (java_idiv size total) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (setv start (if (and (<= (setx _jw (* portion current)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (setv end (if (and (<= (setx _jw (+ start portion)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (when (> end size)
          (setv end size))
        (stringBuffer.append " Section: ")
        (stringBuffer.appendint start)
        (stringBuffer.append " - ")
        (stringBuffer.appendint end)
        (self.logUtil.putF (str stringBuffer) self "initialize()")
        (setv nextFile None)
        (for [index (range start end)]
          (setv nextFile (fileBasicArrayList.get index))
          (if (java_predicate nextFile "isDirectory")
            None
            (. (FileUtil.getInstance) (copyToCloud nextFile path realPath cloud overwriteNewer overwriteAll))))
        (self.logUtil.putF "Copied Files To Cloud" self "initialize()"))
      (return True)
      (except [e Exception]
        (self.logUtil.put "Unable to copy installer files into cloud" self "initialize()" e)
        (return False)))
    None))

; from org.allbinary.globals.PATH_GLOBALS import PATH_GLOBALS
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.AbIOSystem import AbIOSystem
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.FileUtil import FileUtil
; from org.allbinary.logic.io.file.directory.Directory import Directory
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList

