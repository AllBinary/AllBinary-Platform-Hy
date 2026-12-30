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
; package org.allbinary.log
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FileLog []
  (setv #^ object CLASS_LOCK_OBJECT None)
  (setv #^ StringUtil stringUtil None)
  (setv #^ int logLength 33000000)
  (setv #^ str logPath "g:\\log\\")
  (setv #^ str extension None)
  (setv #^ str fileName None)
  (setv #^ str backupFileName None)
  (setv #^ str ORG_ALLBINARY "org.allbinary: ")
  (setv #^ bool firstTime True)
  (setv #^ File logFile None)
  (setv #^ File logFileBak None)
  (setv #^ BufferedWriter fileOut None)
  (setv #^ int backupIndex 0)
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    None)
  (defn [staticmethod] createLogFile []
    (import java.io.File [File])
    (import java.io.FileWriter [FileWriter])
    (with [(java_monitor FileLog.CLASS_LOCK_OBJECT)]
      (try
        (setv FileLog.logFile (File FileLog.logPath FileLog.fileName))
        (if (not FileLog.firstTime)
          (setv FileLog.fileOut (BufferedWriter (FileWriter FileLog.logFile)))
          (do
            (setv FileLog.firstTime False)
            (setv raFile (RandomAccessFile FileLog.logFile "rw"))
            (raFile.seek (raFile.length))
            (setv FileLog.fileOut (BufferedWriter (FileWriter (raFile.getFD))))))
        (setv canWrite (FileLog.logFile.canWrite))
        (return canWrite)
        (except [e Exception]
          (print (+ "Error Creating Log: " (java_str e)))
          (return False))))
    None)
  (defn [staticmethod] createLogFileBackup []
    (import java.io.BufferedReader [BufferedReader])
    (import java.io.File [File])
    (import java.io.FileWriter [FileWriter])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (with [(java_monitor FileLog.CLASS_LOCK_OBJECT)]
      (try
        (setv stringMaker (StringMaker))
        (setv FileLog.logFileBak (File FileLog.logPath (str (. (stringMaker.append FileLog.backupFileName) (append (. (CommonSeps.getInstance) PERIOD)) (appendint FileLog.backupIndex)))))
        (while (java_predicate FileLog.logFileBak "isFile")
          (setv FileLog.backupIndex (if (!= FileLog.backupIndex 2147483647) (+ FileLog.backupIndex 1) (- 2147483648)))
          (stringMaker.delete 0 (stringMaker.length))
          (setv FileLog.logFileBak (File FileLog.logPath (str (. (stringMaker.append FileLog.backupFileName) (append (. (CommonSeps.getInstance) PERIOD)) (appendint FileLog.backupIndex))))))
        (setv line "")
        (setv tmpOut (BufferedWriter (FileWriter FileLog.logFileBak)))
        (setv tmpIn (BufferedReader (FileReader FileLog.logFile)))
        (while (tmpIn.ready)
          (setv line (tmpIn.readLine))
          (tmpOut.write line 0 (len line))
          (tmpOut.newLine))
        (tmpOut.flush)
        (tmpOut.close)
        (tmpIn.close)
        (FileLog.logFile.delete)
        (return True)
        (except [e Exception]
          (print (+ "Error Creating Backup: " (java_str e)))
          (return False))))
    None)
  (defn [staticmethod] put_j3_1 [#^ str specialMessage #^ object anyType #^ str functionName]
    (with [(java_monitor FileLog.CLASS_LOCK_OBJECT)]
      (return ((getattr FileLog "put_j4_1" FileLog.put) specialMessage anyType functionName None)))
    None)
  (defn [staticmethod] put_j4_1 [#^ str specialMessage #^ object anyType #^ str functionName #^ BaseException exception]
    (import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
    (with [(java_monitor FileLog.CLASS_LOCK_OBJECT)]
      (try
        (when (= FileLog.firstTime True)
          (FileLog.createLogFileBackup)
          (when (= (FileLog.createLogFile) False)
            (return (str "Log File Creation Error"))))
        (setv length (FileLog.logFile.length))
        (when (> length FileLog.logLength)
          (when (or (not (FileLog.createLogFileBackup)) (= (FileLog.createLogFile) False))
            (return (str "Couldn't Create a Backup file"))))
        (setv className (java_new_string FileLog.stringUtil.NULL_STRING))
        (when (is functionName None)
          (setv functionName (java_new_string FileLog.stringUtil.NULL_STRING)))
        (when (is specialMessage None)
          (setv specialMessage (java_new_string FileLog.stringUtil.NULL_STRING)))
        (when (is-not (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType))) None)
          (setv className (java_new_string (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType))))))
        (setv message (. (LogFormatUtil.getInstance) (get className functionName specialMessage exception)))
        (FileLog.fileOut.write message 0 (len message))
        (FileLog.fileOut.newLine)
        (FileLog.fileOut.flush)
        (return (java_new_string (+ (if (is-not FileLog.ORG_ALLBINARY None) FileLog.ORG_ALLBINARY "null") (if (is-not message None) message "null"))))
        (except [e Exception]
          (return (java_new_string (+ "Error: " (java_str e)))))))
    None)
  (defn [staticmethod] put_j3_2 [#^ str specialMessage #^ str className #^ str functionName]
    (with [(java_monitor FileLog.CLASS_LOCK_OBJECT)]
      (return (FileLog.put specialMessage className functionName None)))
    None)
  (defn [staticmethod] put_j4_2 [#^ str specialMessage #^ str className #^ str functionName #^ Exception exception]
    (import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
    (with [(java_monitor FileLog.CLASS_LOCK_OBJECT)]
      (try
        (when (= FileLog.firstTime True)
          (FileLog.createLogFileBackup)
          (when (= (FileLog.createLogFile) False)
            (return (str "Log File Creation Error"))))
        (setv length (FileLog.logFile.length))
        (when (> length FileLog.logLength)
          (when (or (not (FileLog.createLogFileBackup)) (= (FileLog.createLogFile) False))
            (return (str "Couldn't Create a Backup file"))))
        (when (is functionName None)
          (setv functionName (java_new_string FileLog.stringUtil.NULL_STRING)))
        (when (is specialMessage None)
          (setv specialMessage (java_new_string FileLog.stringUtil.NULL_STRING)))
        (setv message (. (LogFormatUtil.getInstance) (get className functionName specialMessage exception)))
        (FileLog.fileOut.write message 0 (len message))
        (FileLog.fileOut.newLine)
        (FileLog.fileOut.flush)
        (return (java_new_string (+ (if (is-not FileLog.ORG_ALLBINARY None) FileLog.ORG_ALLBINARY "null") (if (is-not message None) message "null"))))
        (except [e Exception]
          (return (java_new_string (+ "Error: " (java_str e)))))))
    None)
  (defn [staticmethod] put [#* args]
    (when (and (= (len args) 3) True (or (is (get args 0) None) (isinstance (get args 0) str)) (or (is (get args 1) None) (isinstance (get args 1) str)) (or (is (get args 2) None) (isinstance (get args 2) str)))
      (return (FileLog.put_j3_2 #* args)))
    (when (= (len args) 3)
      (return (FileLog.put_j3_1 #* args)))
    (when (and (= (len args) 4) True (or (is (get args 0) None) (isinstance (get args 0) str)) (or (is (get args 2) None) (isinstance (get args 2) str)) (not (isinstance (get args 3) #(str list int float))))
      (return (FileLog.put_j4_1 #* args)))
    (when (= (len args) 4)
      (return (FileLog.put_j4_2 #* args)))
    (return ((getattr FileLog (+ "put_j" (str (len args)))) #* args)))
  (defn [staticmethod] getFilePath []
    (return (+ (if (is-not FileLog.logPath None) FileLog.logPath "null") (if (is-not FileLog.fileName None) FileLog.fileName "null")))))

; from java.io.BufferedReader import BufferedReader
; from java.io.BufferedWriter import BufferedWriter
; from java.io.File import File
; from java.io.FileReader import FileReader
; from java.io.FileWriter import FileWriter
; from java.io.RandomAccessFile import RandomAccessFile
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.communication.log.LogFormatUtil import LogFormatUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
(defn _FileLog_CLASS_LOCK_OBJECT []
  (return (object)))

(lazy_static FileLog "CLASS_LOCK_OBJECT" _FileLog_CLASS_LOCK_OBJECT)
(defn _FileLog_stringUtil []
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (StringUtil.getInstance)))

(lazy_static FileLog "stringUtil" _FileLog_stringUtil)
(defn _FileLog_extension []
  (return (str "dat")))

(lazy_static FileLog "extension" _FileLog_extension)
(defn _FileLog_fileName []
  (return (java_new_string (+ "log." (if (is-not FileLog.extension None) FileLog.extension "null")))))

(lazy_static FileLog "fileName" _FileLog_fileName)
(defn _FileLog_backupFileName []
  (return (+ FileLog.fileName ".bak")))

(lazy_static FileLog "backupFileName" _FileLog_backupFileName)
(defn _FileLog_logFile []
  (import java.io.File [File])
  (return (File FileLog.logPath FileLog.fileName)))

(lazy_static FileLog "logFile" _FileLog_logFile)
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.io.BufferedWriter [BufferedWriter])
(import java.io.FileReader [FileReader])

