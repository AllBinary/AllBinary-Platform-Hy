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
; package org.allbinary.data.tables.workflow
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.communication.sql.AbSqlBean [AbSqlBean])
(import org.allbinary.data.tables.workflow.WorkFlowEntityInterface [WorkFlowEntityInterface])
(defclass [java_inherited_overloads] WorkFlowEntity [#* (java_bases AbSqlBean WorkFlowEntityInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "abeClientInformation" None))
    (. (vars self) (setdefault "tableName" None))
    (. (vars self) (setdefault "METHOD_GET" None))
    (. (vars self) (setdefault "METHOD_UPDATE" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory [ServiceClientInformationInterfaceFactory])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
    (setv self.tableName "workflows")
    (setv self.METHOD_GET "get()")
    (setv self.METHOD_UPDATE "update")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.UserDbInitInfo [UserDbInitInfo])
    (. (super) (__init__ (UserDbInitInfo)))
    (__class__._init_fields self)
    (self.setTableName self.tableName)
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
  (defn delete [self #^ str name #^ str storeName]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.control.workflow.WorkFlowData [WorkFlowData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv keysAndValues (. (StdUtil.getInstance) (createHashMap)))
      (keysAndValues.put (. (WorkFlowData.getInstance) NAME) name)
      (keysAndValues.put (. (StoreFrontData.getInstance) NAME) storeName)
      (java_super_call (super) "deleteWhere" keysAndValues)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.SUCCESS self self.commonStrings.delete))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.commonStrings.delete e))))
    None)
  (defn get_j2 [self #^ str name #^ str storeName]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.control.workflow.DbWorkFlowFactory [DbWorkFlowFactory])
    (import org.allbinary.logic.control.workflow.WorkFlowData [WorkFlowData])
    (import org.allbinary.logic.control.workflow.WorkFlowInterface [WorkFlowInterface])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv keysAndValues (. (StdUtil.getInstance) (createHashMap)))
      (keysAndValues.put (. (WorkFlowData.getInstance) NAME) name)
      (keysAndValues.put (. (StoreFrontData.getInstance) NAME) storeName)
      (setv hashMap (java_super_call (super) "getRow" keysAndValues))
      (return (. (DbWorkFlowFactory.getInstance) (getInstance self.abeClientInformation hashMap)))
      (except [e LicensingException]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.METHOD_GET e))
        (raise e))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.METHOD_GET e))
        (raise e)))
    None)
  (defn get_j1 [self #^ str storeName]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.control.workflow.DbWorkFlowFactory [DbWorkFlowFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv workFlowsVector (BasicArrayListD))
      (setv keysAndValues (. (StdUtil.getInstance) (createHashMap)))
      (keysAndValues.put (. (StoreFrontData.getInstance) NAME) storeName)
      (setv hashMapVector (java_super_call (super) "getRows" keysAndValues))
      (setv size (hashMapVector.size))
      (for [i (range 0 size)]
        (setv workFlowHashMap (hashMapVector.get i))
        (when (is-not workFlowHashMap None)
          (workFlowsVector.add (. (DbWorkFlowFactory.getInstance) (getInstance self.abeClientInformation workFlowHashMap)))))
      (return workFlowsVector)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.METHOD_GET e))
        (return None)))
    None)
  (defn get [self #* args]
    (setv implementation (__class__.__dict__.get (+ "get_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (get #* args))))
  (defn update [self #^ HashMap updatedValues]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.control.workflow.WorkFlowData [WorkFlowData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv wherekeysAndValues (. (StdUtil.getInstance) (createHashMap)))
      (wherekeysAndValues.put (. (WorkFlowData.getInstance) NAME) (updatedValues.get (. (WorkFlowData.getInstance) NAME)))
      (wherekeysAndValues.put (. (StoreFrontData.getInstance) NAME) (updatedValues.get (. (StoreFrontData.getInstance) NAME)))
      (java_super_call (super) "updateWhere" wherekeysAndValues updatedValues)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.METHOD_UPDATE e))))
    None)
  (defn createTableStatement [self]
    (import org.allbinary.business.DynamicObjectData [DynamicObjectData])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.logic.control.workflow.WorkFlowData [WorkFlowData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv workFlowData (WorkFlowData.getInstance))
    (setv stringBuffer (StringMaker))
    (. (stringBuffer.append self.sqlStrings.CREATE_TABLE) (append self.tableName) (append self.sqlStrings.START) (append workFlowData.NAME) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append (. (StoreFrontData.getInstance) NAME)) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append DynamicObjectData.NAME) (append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL) (append workFlowData.DATA) (append self.sqlTypeStrings.BLOB_NOT_NULL) (append (. (EntryData.getInstance) TIMECREATED)) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append (. (EntryData.getInstance) LASTMODIFIED)) (append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL) (append self.sqlStrings.PRIMARY_KEY) (append workFlowData.NAME) (append self.sqlStrings.END))
    (return (str stringBuffer)))
  (defn createTable [self]
    (return (java_super_call (super) "createTable" (self.createTableStatement))))
  (defn dropTable [self]
    (return (java_super_call (super) "dropTable"))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.DynamicObjectData import DynamicObjectData
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.init.db.UserDbInitInfo import UserDbInitInfo
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.workflow.DbWorkFlowFactory import DbWorkFlowFactory
; from org.allbinary.logic.control.workflow.WorkFlowData import WorkFlowData
; from org.allbinary.logic.control.workflow.WorkFlowInterface import WorkFlowInterface
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory import ServiceClientInformationInterfaceFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

