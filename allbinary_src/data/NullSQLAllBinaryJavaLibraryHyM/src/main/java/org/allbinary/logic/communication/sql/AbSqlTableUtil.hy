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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AbSqlTableUtil []
  (setv #^ AbSqlTableUtil instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.lockObject (object))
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
  (defn backupTable [self #^ AbSqlTable abSqlTable]
    (with [(java_monitor self.lockObject)]
      (setv tableName (abSqlTable.getTableName))
      (return (+ (if (is-not self.TABLE_LABEL None) self.TABLE_LABEL "null") (if (is-not tableName None) tableName "null") " Backup Failed")))
    None)
  (defn restoreTable [self #^ AbSqlTable abSqlTable #^ Portion portion]
    (import org.allbinary.business.installer.Portion [Portion])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (with [(java_monitor self.lockObject)]
      (setv tableName (abSqlTable.getTableName))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append self.TABLE_LABEL)
      (stringBuffer.append tableName)
      (stringBuffer.append " Restoration Failed")
      (return (str stringBuffer)))
    None))

; from org.allbinary.business.installer.Portion import Portion
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.logic.communication.sql.SqlStrings [SqlStrings])
(defn _AbSqlTableUtil_instance []
  (return (AbSqlTableUtil)))

(lazy_static AbSqlTableUtil "instance" _AbSqlTableUtil_instance)

