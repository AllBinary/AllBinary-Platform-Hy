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
; package org.allbinary.data.tables.staticpages
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.communication.sql.AbSqlBean [AbSqlBean])
(import org.allbinary.data.tables.staticpages.StaticPagesEntityInterface [StaticPagesEntityInterface])
(defclass [java_inherited_overloads] StaticPagesEntity [#* (java_bases AbSqlBean StaticPagesEntityInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "basicItemData" None))
    (. (vars self) (setdefault "TABLENAME" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.business.user.commerce.inventory.item.BasicItemData [BasicItemData])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.basicItemData (BasicItemData.getInstance))
    (setv self.TABLENAME "staticpages")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.StaticPagesDbInitInfo [StaticPagesDbInitInfo])
    (. (super) (__init__ (StaticPagesDbInitInfo)))
    (__class__._init_fields self)
    (self.setTableName self.TABLENAME)
    None)
  (defn insert [self #^ BasicArrayList values]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (java_super_call (super) "insert" values)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.SUCCESS self self.INSERT))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.INSERT e))))
    None)
  (defn getFile [self #^ str store #^ str keywords]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.control.search.SearchData [SearchData])
    (setv whereHashMap (. (StdUtil.getInstance) (createHashMap)))
    (whereHashMap.put (. (StoreFrontData.getInstance) NAME) store)
    (whereHashMap.put self.basicItemData.KEYWORDS keywords)
    (setv file (java_super_call (super) "getField" whereHashMap SearchData.PAGE))
    (return file))
  (defn delete [self #^ str keywords]
    (java_super_call (super) "deleteWhere" self.basicItemData.KEYWORDS keywords)
    None)
  (defn dropTable [self]
    (setv returnStr (java_super_call (super) "dropTable"))
    (return returnStr))
  (defn update [self #^ HashMap updatedValues]
    (import java.util.HashMap [HashMap])
    (java_super_call (super) "updateWhere" self.basicItemData.KEYWORDS (updatedValues.get self.basicItemData.KEYWORDS) updatedValues)
    None)
  (defn createTableStatement [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.logic.control.search.SearchData [SearchData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (. (stringBuffer.append self.sqlStrings.CREATE_TABLE) (append self.TABLENAME) (append self.sqlStrings.START) (append (. (StoreFrontData.getInstance) NAME)) (append self.sqlTypeStrings.SIXTY_CHAR_COLUMN_NOT_NULL) (append self.basicItemData.KEYWORDS) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append SearchData.PAGE) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append self.sqlStrings.PRIMARY_KEY) (append (. (StoreFrontData.getInstance) NAME)) (append (. (CommonSeps.getInstance) COMMA_SEP)) (append self.basicItemData.KEYWORDS) (append self.sqlStrings.END))
    (return (str stringBuffer)))
  (defn createTable [self]
    (return (java_super_call (super) "createTable" (self.createTableStatement)))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.init.db.StaticPagesDbInitInfo import StaticPagesDbInitInfo
; from org.allbinary.business.user.commerce.inventory.item.BasicItemData import BasicItemData
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.search.SearchData import SearchData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

