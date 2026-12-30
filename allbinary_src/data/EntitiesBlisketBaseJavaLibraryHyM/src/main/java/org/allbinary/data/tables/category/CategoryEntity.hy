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
; package org.allbinary.data.tables.category
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.communication.sql.AbSqlBean [AbSqlBean])
(import org.allbinary.data.tables.category.CategoryEntityInterface [CategoryEntityInterface])
(defclass [java_inherited_overloads] CategoryEntity [#* (java_bases AbSqlBean CategoryEntityInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "tableName" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.tableName "categories")
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 0)
        (__class__._constructor0 self #* args))
    None)
  (defn _constructor1 [self #^ CategoryFactoryInterface categoryFactoryInterface]
    (__class__._java_defaults self)
    (import org.allbinary.business.category.CategoryFactoryInterface [CategoryFactoryInterface])
    (import org.allbinary.business.init.db.InventoryDbInitInfo [InventoryDbInitInfo])
    (. (super) (__init__ (InventoryDbInitInfo)))
    (__class__._init_fields self)
    (self.setTableName self.tableName)
    None)
  (defn _constructor0 [self]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.InventoryDbInitInfo [InventoryDbInitInfo])
    (. (super) (__init__ (InventoryDbInitInfo)))
    (__class__._init_fields self)
    (self.setTableName self.tableName)
    None)
  (defn insert_j1_1 [self #^ Category category]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.category.Category [Category])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv categoryVector (category.toVector))
      (setv values (BasicArrayListD))
      (values.add (categoryVector.get 0))
      (values.add (categoryVector.get 1))
      (java_super_call (super) "insert" values)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.SUCCESS self self.INSERT))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.INSERT e))))
    None)
  (defn delete [self #^ str value]
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (java_super_call (super) "deleteWhere" (. (CategoryData.getInstance) NAME) value)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.SUCCESS self self.commonStrings.delete))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.commonStrings.delete e))))
    None)
  (defn createTableStatement [self]
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.sqlStrings.CREATE_TABLE)
    (stringBuffer.append self.tableName)
    (stringBuffer.append self.sqlStrings.START)
    (stringBuffer.append (. (CategoryData.getInstance) NAME))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (. (CategoryData.getInstance) LEVEL))
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append self.sqlStrings.PRIMARY_KEY)
    (stringBuffer.append (. (CategoryData.getInstance) NAME))
    (stringBuffer.append self.sqlStrings.END)
    (return (str stringBuffer)))
  (defn createTable [self]
    (return (java_super_call (super) "createTable" (self.createTableStatement))))
  (defn update [self #^ HashMap updatedValues]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (java_super_call (super) "updateWhere" (. (CategoryData.getInstance) NAME) (updatedValues.get (. (CategoryData.getInstance) NAME)) updatedValues)
    None)
  (defn dropTable [self]
    (return (java_super_call (super) "dropTable")))
  (defn insert_j1_2 [self #^ BasicArrayList values]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (java_super_call (super) "insert" values)
    None)
  (defn insert [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Category")))))
      (return ((. (get __class__.__dict__ "insert_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "insert_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "insert_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (insert #* args)))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.category.Category import Category
; from org.allbinary.business.category.CategoryData import CategoryData
; from org.allbinary.business.category.CategoryFactoryInterface import CategoryFactoryInterface
; from org.allbinary.business.init.db.InventoryDbInitInfo import InventoryDbInitInfo
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

