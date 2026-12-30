; 
; AllBinary Open License Version 1 
; Copyright (c) 2002 AllBinary 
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
; package org.allbinary.data.tables.generator
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.communication.sql.AbSqlBean [AbSqlBean])
(import org.allbinary.data.tables.generator.IdGeneratorEntityInterface [IdGeneratorEntityInterface])
(defclass [java_inherited_overloads] IdGeneratorEntity [#* (java_bases AbSqlBean IdGeneratorEntityInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "tableName_pIdGeneratorEntity" None))
    (. (vars self) (setdefault "tableData" None))
    (. (vars self) (setdefault "NAME" None))
    (. (vars self) (setdefault "VALUE" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.tableName_pIdGeneratorEntity "idgenerator")
    (when (not-in "tableData" (vars self))
      (setv self.tableData None))
    (setv self.NAME "NAME")
    (setv self.VALUE "VALUE")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.UserDbInitInfo [UserDbInitInfo])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (. (super) (__init__ (UserDbInitInfo)))
    (__class__._init_fields self)
    (setv self.tableData (str (. (StringMaker) (append self.sqlStrings.CREATE_TABLE) (append self.tableName_pIdGeneratorEntity) (append self.sqlStrings.START) (append self.NAME) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append self.VALUE) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append self.sqlStrings.PRIMARY_KEY) (append self.NAME) (append self.sqlStrings.END))))
    (java_super_call (super) "setTableName" self.tableName_pIdGeneratorEntity)
    None)
  (defn get [self #^ str name]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv keysAndValues (. (StdUtil.getInstance) (createHashMap)))
    (keysAndValues.put self.NAME name)
    (setv hashMap (java_super_call (super) "getRow" keysAndValues))
    (when (!= (java_compare_to (hashMap.get self.NAME) name) 0)
      (raise (Exception "results do not match")))
    (setv value (hashMap.get self.VALUE))
    (return (java_parse_int value 10 64)))
  (defn insert [self #^ BasicArrayList values]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (java_super_call (super) "insert" values)
      (self.logUtil.putF self.commonStrings.SUCCESS self self.INSERT)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.FAILURE self self.INSERT e)))
    None)
  (defn delete [self #^ str value]
    (try
      (java_super_call (super) "deleteWhere" self.NAME value)
      (self.logUtil.putF self.commonStrings.SUCCESS self self.commonStrings.delete)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.FAILURE self self.commonStrings.delete e)))
    None)
  (defn update_j2 [self #^ str name #^ int value]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv map (. (StdUtil.getInstance) (createHashMap)))
    (map.put self.NAME name)
    (map.put self.VALUE (str value))
    (self.update map)
    None)
  (defn update_j1 [self #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (java_super_call (super) "updateWhere" self.NAME (hashMap.get self.NAME) hashMap)
    None)
  (defn update [self #* args]
    (setv implementation (__class__.__dict__.get (+ "update_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (update #* args))))
  (defn createTable [self]
    (setv returnStr (java_super_call (super) "createTable" self.tableData))
    (return returnStr))
  (defn dropTable [self]
    (return (java_super_call (super) "dropTable")))
  (defn deleteWhere [self #^ str key #^ str value]
    (java_super_call (super) "deleteWhere" key value)
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.init.db.UserDbInitInfo import UserDbInitInfo
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker

