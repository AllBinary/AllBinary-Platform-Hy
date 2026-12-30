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
; package org.allbinary.business.init
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.business.init.InitSql [InitSql])
(defclass [java_inherited_overloads] InitInfoEntity [InitSql]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "NAME" None))
    (. (vars self) (setdefault "NOTHING" None))
    (. (vars self) (setdefault "tableName_pInitInfoEntity" None))
    (. (vars self) (setdefault "tableData" None))
    (. (vars self) (setdefault "NOT_IN_DB" None))
    (. (vars self) (setdefault "METHOD_GET" None))
    (. (vars self) (setdefault "METHOD_IS" None))
    (. (vars self) (setdefault "METHOD_ADD" None))
    (. (vars self) (setdefault "CREATED_SUCCESS" None))
    (. (vars self) (setdefault "FAILED_TO_CREATE" None))
    None)
  (defn _init_fields [self]
    (setv self.NAME "InitInfoEntity")
    (setv self.NOTHING "NOTHING")
    (setv self.tableName_pInitInfoEntity "initdata")
    (when (not-in "tableData" (vars self))
      (setv self.tableData None))
    (setv self.NOT_IN_DB "Not In DB")
    (setv self.METHOD_GET "get()")
    (setv self.METHOD_IS "is()")
    (setv self.METHOD_ADD "add()")
    (setv self.CREATED_SUCCESS " Created Successfully")
    (setv self.FAILED_TO_CREATE "Failed to create ")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.InitInfo [InitInfo])
    (import org.allbinary.business.init.InitInfo [InitInfo])
    (import org.allbinary.business.init.InitInfo [InitInfo])
    (import org.allbinary.business.init.db.UserDbInitInfo [UserDbInitInfo])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (. (super) (__init__ (UserDbInitInfo)))
    (__class__._init_fields self)
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.sqlStrings.CREATE_TABLE)
    (stringBuffer.append self.tableName_pInitInfoEntity)
    (stringBuffer.append self.sqlStrings.START)
    (stringBuffer.append self.NOTHING)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (. (InitInfo.getInstance) TESTING))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (. (InitInfo.getInstance) TESTHTMLPATH))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (. (InitInfo.getInstance) MAINPATH))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append self.sqlStrings.PRIMARY_KEY)
    (stringBuffer.append self.NOTHING)
    (stringBuffer.append self.sqlStrings.END)
    (setv self.tableData (str stringBuffer))
    (self.setTable self.tableName_pInitInfoEntity)
    None)
  (defn get [self]
    (import org.allbinary.business.init.InitInfo [InitInfo])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv keyAndValue (. (StdUtil.getInstance) (createHashMap)))
      (keyAndValue.put self.NOTHING self.NOTHING)
      (setv hashMap (self.getRow keyAndValue))
      (if (is-not hashMap None)
        (do
          (. (InitInfo.getInstance) (set hashMap))
          (return True))
        (do
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADER))
            (PreLogUtil.put self.NOT_IN_DB self.NAME self.METHOD_GET))
          (return False)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADERERROR))
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self.NAME self.METHOD_GET e))
        (return False)))
    None)
  (defn is_ [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv keyAndValue (. (StdUtil.getInstance) (createHashMap)))
      (keyAndValue.put self.NOTHING self.NOTHING)
      (setv hashMap (self.getRow keyAndValue))
      (if (is-not hashMap None)
        (return True)
        (do
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADER))
            (PreLogUtil.put self.NOT_IN_DB self.NAME self.METHOD_IS))
          (return False)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADERERROR))
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self.NAME self.METHOD_IS e))
        (return False)))
    None)
  (defn update [self]
    (import org.allbinary.business.init.InitInfo [InitInfo])
    (self.updateWhere self.NOTHING self.NOTHING (. (InitInfo.getInstance) (toHashMap)))
    None)
  (defn add [self]
    (import org.allbinary.business.init.InitInfo [InitInfo])
    (import org.allbinary.business.init.InitInfo [InitInfo])
    (import org.allbinary.business.init.InitInfo [InitInfo])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv values (BasicArrayListD))
      (values.add self.NOTHING)
      (values.add (. (InitInfo.getInstance) (getTesting)))
      (values.add (. (InitInfo.getInstance) (getTestHtmlPath)))
      (values.add (. (InitInfo.getInstance) (getMainPath)))
      (self.insert values)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PRELOADERERROR))
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self.NAME self.METHOD_ADD e))))
    None)
  (defn createTable [self]
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (if (java_super_call (super) "createTable" self.tableData)
      (return (+ (if (is-not self.tableName_pInitInfoEntity None) self.tableName_pInitInfoEntity "null") (if (is-not self.CREATED_SUCCESS None) self.CREATED_SUCCESS "null")))
      (do
        (setv stringBuffer (StringMaker))
        (stringBuffer.append self.FAILED_TO_CREATE)
        (stringBuffer.append self.tableData)
        (stringBuffer.append (. (AbPathData.getInstance) EXTENSION_SEP))
        (return (str stringBuffer))))
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.init.db.UserDbInitInfo import UserDbInitInfo
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringMaker import StringMaker

