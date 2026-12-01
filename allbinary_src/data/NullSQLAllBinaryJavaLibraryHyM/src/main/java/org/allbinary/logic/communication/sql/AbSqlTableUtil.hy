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
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AbSqlTableUtil []
  (setv #^ AbSqlTableUtil instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.TABLE_LABEL "Table: ")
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
  (defn backupTable [self abSqlTable]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_backupTable_unlocked") (__get__ self __class__)) abSqlTable)))
    None)
  (defn _backupTable_unlocked [self abSqlTable]
    (setv tableName (abSqlTable.getTableName))
    (return (+ self.TABLE_LABEL tableName " Backup Failed")))
  (defn restoreTable [self abSqlTable portion]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_restoreTable_unlocked") (__get__ self __class__)) abSqlTable portion)))
    None)
  (defn _restoreTable_unlocked [self abSqlTable portion]
    (import org.allbinary.business.installer.Portion [Portion])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv tableName (abSqlTable.getTableName))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.TABLE_LABEL)
    (stringBuffer.append tableName)
    (stringBuffer.append " Restoration Failed")
    (return (str stringBuffer))))

; from org.allbinary.business.installer.Portion import Portion
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.logic.communication.sql.SqlStrings [SqlStrings])
(defn _AbSqlTableUtil_instance []
  (return (AbSqlTableUtil)))

(lazy_static AbSqlTableUtil "instance" _AbSqlTableUtil_instance)

