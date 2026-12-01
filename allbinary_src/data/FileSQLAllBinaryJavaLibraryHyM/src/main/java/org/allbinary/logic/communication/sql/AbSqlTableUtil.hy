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
; package org.allbinary.logic.communication.sql
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import datetime)
(import threading)
(import java.lang.StringBuffer [StringBuilder])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AbSqlTableUtil []
  (setv #^ AbSqlTableUtil instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.EXTENSION ".adb")
    (setv self.END "')\n")
    (setv self.SAVING_BACKUP_PATH "Saving Backup: Path: ")
    (setv self.FILE_LABEL " File: ")
    (setv self.METHOD_RESTORE_TABLE "restoreTable()")
    (setv self.METHOD_BACKUP_TABLE "backupTable()")
    (setv self.METHOD_BACKUP_FILE "backupFile()")
    (setv self.METHOD_GET_OUTPUT_STREAM "getOutputStream()")
    (setv self.TABLE_CREATION_SUCCESS "Table Creation Successful: ")
    (setv self.DROPPED_SUCCESS " Dropped Successfully")
    (setv self.SAVING "Saving: ")
    (setv self.APPENDING "Appending: ")
    (setv self.TABLE_LABEL "Table: ")
    (setv self.BACKUP_SUCCESS " Backup Success")
    (setv self.ERROR_CREATING "Error Creating: ")
    (setv self.TOTAL_LABEL " Total: ")
    (setv self.SECTION_LABEL " Section: ")
    (setv self.DASH " - ")
    (setv self.PORTION_RESTORED " Portion Restored")
    (setv self.specialCharArray ["\n" "\x0c" "\r"])
    (setv self.NEW_LINE "\\n")
    (setv self.stringUtil (StringUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.commonSeps (CommonSeps.getInstance))
    (setv self.sqlStrings (SqlStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return AbSqlTableUtil.instance))
  (defn getOutputStream [self backupPath tableName]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_getOutputStream_unlocked") (__get__ self __class__)) backupPath tableName)))
    None)
  (defn _getOutputStream_unlocked [self backupPath tableName]
    (import org.allbinary.logic.io.AbFileOutputStream [AbFileOutputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import java.io.OutputStream [OutputStream])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv fileName (+ tableName self.EXTENSION))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF (+ self.SAVING tableName) self self.METHOD_GET_OUTPUT_STREAM))
      (setv backupFilePath (AbPath backupPath fileName))
      (setv backupFile (AbFile.createAbFile backupFilePath))
      (when (backupFile.exists)
        (self.backupFile backupFilePath backupPath tableName)
        (backupFile.delete))
      (backupFile.createNewFile)
      (setv outputStream (AbFileOutputStream backupFile))
      (return outputStream)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (self.logUtil.put "Create File" self self.METHOD_GET_OUTPUT_STREAM e))
        (return None)))
    None)
  (defn backupFile [self path backupPath tableName]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_backupFile_unlocked") (__get__ self __class__)) path backupPath tableName)))
    None)
  (defn _backupFile_unlocked [self path backupPath tableName]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.FileUtil [FileUtil])
    (import org.allbinary.logic.io.file.directory.Directory [Directory])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv calendar (datetime.datetime.now))
      (setv timeLong (int (calendar.getTimeInMillis)))
      (setv time (str timeLong))
      (setv stringBuffer (StringMaker))
      (setv fileName (+ tableName self.EXTENSION))
      (stringBuffer.append backupPath)
      (stringBuffer.append (. (AbPathData.getInstance) SEPARATOR))
      (stringBuffer.append time)
      (setv backupAbPath (AbPath (str stringBuffer)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (stringBuffer.delete 0 (stringBuffer.length))
        (stringBuffer.append self.SAVING_BACKUP_PATH)
        (stringBuffer.append (backupAbPath.toFileSystemString))
        (stringBuffer.append self.FILE_LABEL)
        (stringBuffer.append fileName)
        (self.logUtil.putF (str stringBuffer) self self.METHOD_BACKUP_FILE))
      (Directory.create backupAbPath)
      (setv backupFileBak (AbFile.createAbFile (backupAbPath.toFileSystemString)))
      (backupFileBak.createNewFile)
      (. (FileUtil.getInstance) (copy path backupAbPath))
      (return True)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self self.METHOD_BACKUP_FILE e))
        (return False)))
    None)
  (defn convertNewLines [self value]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (setv index 0)
    (setv lastIndex 0)
    (while (< index (len value))
      (setv index (value.find (get self.specialCharArray 0) lastIndex))
      (if (!= index (- 1))
        (do
          (setv nextLine (cut value lastIndex (- index 1) None))
          (stringBuffer.append nextLine)
          (stringBuffer.append self.NEW_LINE)
          (setv lastIndex (+ index 1)))
        (break)))
    (when (< lastIndex (len value))
      (stringBuffer.append (cut value lastIndex (len value) None)))
    (return (str stringBuffer)))
  (defn backupTable [self abSqlTable]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_backupTable_unlocked") (__get__ self __class__)) abSqlTable)))
    None)
  (defn _backupTable_unlocked [self abSqlTable]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.logic.io.file.directory.Directory [Directory])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.globals.PATH_GLOBALS [PATH_GLOBALS])
    (import java.io.OutputStream [OutputStream])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv tableName (abSqlTable.getTableName))
    (try
      (setv count 0)
      (setv sqlStatement (+ (str self.sqlStrings.SELECT_ALL_FROM) tableName))
      (setv path (+ (URLGLOBALS.getMainPath) (. (PATH_GLOBALS.getInstance) BACKUP_PATH)))
      (when (not (Directory.create (AbPath path)))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.putF (+ self.ERROR_CREATING (str path)) self self.METHOD_BACKUP_TABLE)))
      (setv rset (abSqlTable.executeSQLStatement sqlStatement))
      (setv rsmd (rset.getMetaData))
      (setv colNum (rsmd.getColumnCount))
      (setv QUERY_START (str (. (StringBuilder) (append self.sqlStrings.INSERT_INTO) (append tableName) (append self.sqlStrings.VALUES))))
      (setv stringBuffer (StringMaker))
      (setv outputStream (self.getOutputStream path tableName))
      (while (rset.next)
        (stringBuffer.delete 0 (stringBuffer.length))
        (stringBuffer.append QUERY_START)
        (for [i (range 1 colNum)]
          (setv value (rset.getString i))
          (stringBuffer.append (self.convertNewLines value))
          (stringBuffer.append self.sqlStrings.SINGLE_QUOTE_COMMA_SEP))
        (stringBuffer.append (rset.getString colNum))
        (stringBuffer.append self.END)
        (setv sqlStatementLine (str stringBuffer))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.putF (+ self.APPENDING sqlStatementLine) self self.METHOD_BACKUP_TABLE))
        (outputStream.write (list (sqlStatementLine.encode))))
      (. (StreamUtil.getInstance) (close outputStream))
      (return (+ self.TABLE_LABEL tableName self.BACKUP_SUCCESS))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (self.logUtil.put "Backup Table Failed\nSQL Statement" self self.METHOD_BACKUP_TABLE e))
        (return (+ self.TABLE_LABEL tableName " Backup Failed"))))
    None)
  (defn restoreTable [self abSqlTable portion]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_restoreTable_unlocked") (__get__ self __class__)) abSqlTable portion)))
    None)
  (defn _restoreTable_unlocked [self abSqlTable portion]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.business.installer.Portion [Portion])
    (import org.allbinary.logic.io.BufferedLineReader [BufferedLineReader])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.directory.Directory [Directory])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.globals.PATH_GLOBALS [PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv tableName (abSqlTable.getTableName))
    (try
      (setv path (+ (URLGLOBALS.getMainPath) (. (PATH_GLOBALS.getInstance) BACKUP_PATH)))
      (setv current (int (portion.getCurrent)))
      (when (= current 0)
        (when (Directory.create (AbPath path))
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
            (self.logUtil.putF (+ self.ERROR_CREATING (str path)) self self.METHOD_RESTORE_TABLE))))
      (setv backupFile (AbFile.createAbFile path (+ tableName self.EXTENSION)))
      (setv bufferedLineReader (BufferedLineReader backupFile))
      (setv size (bufferedLineReader.getSize))
      (setv section (+ (java_divide size (int (portion.getTotal))) 1))
      (setv start (* section current))
      (setv end (+ start section))
      (when (> end size)
        (setv end size))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append self.TOTAL_LABEL)
      (stringBuffer.append size)
      (stringBuffer.append self.SECTION_LABEL)
      (stringBuffer.append start)
      (stringBuffer.append self.DASH)
      (stringBuffer.append end)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF (str stringBuffer) self self.METHOD_RESTORE_TABLE))
      (bufferedLineReader.readUpToLines start)
      (setv line self.stringUtil.EMPTY_STRING)
      (while (and (< (bufferedLineReader.getCurrent) end) (bufferedLineReader.ready))
        (setv line (bufferedLineReader.readLine))
        (when (> (len line) 1)
          (abSqlTable.executeSQLStatement line)))
      (stringBuffer.append self.commonSeps.SPACE)
      (stringBuffer.append self.TABLE_LABEL)
      (stringBuffer.append tableName)
      (stringBuffer.append self.PORTION_RESTORED)
      (return (str stringBuffer))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGINGERROR))
          (self.logUtil.put "Restore Table Failed\nSQL Statement" self self.METHOD_RESTORE_TABLE e))
        (setv stringBuffer (StringMaker))
        (stringBuffer.append self.TABLE_LABEL)
        (stringBuffer.append tableName)
        (stringBuffer.append " Restoration Failed")
        (return (str stringBuffer))))
    None))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from java.sql.ResultSet import ResultSet
; from java.sql.ResultSetMetaData import ResultSetMetaData
; from java.util.Calendar import Calendar
; from org.allbinary.business.installer.Portion import Portion
; from org.allbinary.logic.io.AbFileOutputStream import AbFileOutputStream
; from org.allbinary.logic.io.BufferedLineReader import BufferedLineReader
; from org.allbinary.logic.io.StreamUtil import StreamUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.FileUtil import FileUtil
; from org.allbinary.logic.io.file.directory.Directory import Directory
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.globals.PATH_GLOBALS import PATH_GLOBALS
; from java.io.OutputStream import OutputStream
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(import org.allbinary.logic.communication.sql.SqlStrings [SqlStrings])
(defn _AbSqlTableUtil_instance []
  (return (AbSqlTableUtil)))

(lazy_static AbSqlTableUtil "instance" _AbSqlTableUtil_instance)

