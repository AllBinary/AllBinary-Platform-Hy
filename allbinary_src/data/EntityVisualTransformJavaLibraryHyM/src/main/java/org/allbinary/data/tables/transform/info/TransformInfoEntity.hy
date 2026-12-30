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
; package org.allbinary.data.tables.transform.info
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.communication.sql.AbSqlBean [AbSqlBean])
(import org.allbinary.data.tables.transform.info.TransformInfoEntityInterface [TransformInfoEntityInterface])
(defclass [java_inherited_overloads] TransformInfoEntity [#* (java_bases AbSqlBean TransformInfoEntityInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "tableName" None))
    (. (vars self) (setdefault "abeClientInformation" None))
    (. (vars self) (setdefault "transformInfoFactoryInterface" None))
    (. (vars self) (setdefault "transformInfoObjectConfigAndManipulatorFactoryInterface" None))
    (. (vars self) (setdefault "transformInfoObjectConfigGeneratorFactoryInterface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory [ServiceClientInformationInterfaceFactory])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.tableName "transforminfo")
    (setv self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
    (when (not-in "transformInfoFactoryInterface" (vars self))
      (setv self.transformInfoFactoryInterface None))
    (when (not-in "transformInfoObjectConfigAndManipulatorFactoryInterface" (vars self))
      (setv self.transformInfoObjectConfigAndManipulatorFactoryInterface None))
    (when (not-in "transformInfoObjectConfigGeneratorFactoryInterface" (vars self))
      (setv self.transformInfoObjectConfigGeneratorFactoryInterface None))
    None)
  (defn __init__ [self #^ TransformInfoObjectConfigGeneratorFactoryInterface transformInfoObjectConfigGeneratorFactoryInterface #^ TransformInfoObjectConfigAndManipulatorFactoryBase transformInfoObjectConfigAndManipulatorFactoryInterface #^ TransformInfoFactoryInterface transformInfoFactoryInterface]
    (__class__._java_defaults self)
    (import org.allbinary.business.init.db.UserDbInitInfo [UserDbInitInfo])
    (import org.allbinary.logic.visual.transform.info.TransformInfoFactoryInterface [TransformInfoFactoryInterface])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactoryBase [TransformInfoObjectConfigAndManipulatorFactoryBase])
    (import org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGeneratorFactoryInterface [TransformInfoObjectConfigGeneratorFactoryInterface])
    (. (super) (__init__ (UserDbInitInfo)))
    (__class__._init_fields self)
    (self.setTableName self.tableName)
    (setv self.transformInfoObjectConfigGeneratorFactoryInterface transformInfoObjectConfigGeneratorFactoryInterface)
    (setv self.transformInfoObjectConfigAndManipulatorFactoryInterface transformInfoObjectConfigAndManipulatorFactoryInterface)
    (setv self.transformInfoFactoryInterface transformInfoFactoryInterface)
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
  (defn delete [self #^ str value]
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (java_super_call (super) "deleteWhere" (. (TransformInfoData.getInstance) NAME) value)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF self.commonStrings.SUCCESS self self.commonStrings.delete))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.commonStrings.delete e))))
    None)
  (defn get [self #^ str name #^ HashMap propertiesHashMap #^ PageContext pageContext]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.control.crypt.Encoder [Encoder])
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (setv transformInfoData (TransformInfoData.getInstance))
    (setv keysAndValues (. (StdUtil.getInstance) (createHashMap)))
    (keysAndValues.put transformInfoData.NAME name)
    (setv hashMap (java_super_call (super) "getRow" keysAndValues))
    (if (is-not hashMap None)
      (do
        (setv anyType (hashMap.get transformInfoData.OBJECTCONFIG))
        (when (is-not anyType None)
          (setv string anyType)
          (hashMap.put transformInfoData.OBJECTCONFIG (java_new_string (Encoder.decode string))))
        (setv objectData (hashMap.get transformInfoData.DATA))
        (when (is-not objectData None)
          (setv string objectData)
          (hashMap.put transformInfoData.DATA (java_new_string (Encoder.decode string))))
        (return (self.transformInfoFactoryInterface.getInstance hashMap propertiesHashMap pageContext)))
      (return None))
    None)
  (defn getObjectConfigs [self #^ str storeName]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.logic.control.crypt.Encoder [Encoder])
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (setv objectConfigVector (BasicArrayListD))
    (setv objectConfigColumnVector (self.getColumnWhere (. (TransformInfoData.getInstance) OBJECTCONFIG) (. (StoreFrontData.getInstance) NAME) storeName))
    (setv size (objectConfigColumnVector.size))
    (for [i (range 0 size)]
      (setv objectConfigString (objectConfigColumnVector.get i))
      (setv objectConfigString (java_new_string (Encoder.decode objectConfigString)))
      (objectConfigVector.add ((if (= (. (type self.transformInfoObjectConfigAndManipulatorFactoryInterface) __name__) "TransformInfoObjectConfigAndManipulatorFactoryBase") (getattr self.transformInfoObjectConfigAndManipulatorFactoryInterface "getInstance_j3_2" self.transformInfoObjectConfigAndManipulatorFactoryInterface.getInstance) self.transformInfoObjectConfigAndManipulatorFactoryInterface.getInstance) self.abeClientInformation self ((getattr DomDocumentHelper "create_j1_2" DomDocumentHelper.create) objectConfigString))))
    (return objectConfigVector))
  (defn getNames [self #^ str storeName]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (setv viewNameVector (BasicArrayListD))
    (setv columnVector (self.getColumnWhere (. (TransformInfoData.getInstance) NAME) (. (StoreFrontData.getInstance) NAME) storeName))
    (setv size (columnVector.size))
    (for [i (range 0 size)]
      (setv viewNameString (columnVector.get i))
      (viewNameVector.add viewNameString))
    (return viewNameVector))
  (defn createTableStatement [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (setv transformInfoData (TransformInfoData.getInstance))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.sqlStrings.CREATE_TABLE)
    (stringBuffer.append self.tableName)
    (stringBuffer.append self.sqlStrings.START)
    (stringBuffer.append transformInfoData.NAME)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append (. (StoreFrontData.getInstance) NAME))
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append transformInfoData.OBJECTFILENAME)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append transformInfoData.OBJECT)
    (stringBuffer.append self.sqlTypeStrings.BLOB_NOT_NULL)
    (stringBuffer.append transformInfoData.OBJECTCONFIGFILENAME)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append transformInfoData.OBJECTCONFIG)
    (stringBuffer.append self.sqlTypeStrings.BLOB_NOT_NULL)
    (stringBuffer.append transformInfoData.TEMPLATEFILENAME)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append transformInfoData.TEMPLATE)
    (stringBuffer.append self.sqlTypeStrings.BLOB_NOT_NULL)
    (stringBuffer.append transformInfoData.DATAFILENAME)
    (stringBuffer.append self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
    (stringBuffer.append transformInfoData.DATA)
    (stringBuffer.append self.sqlTypeStrings.BLOB_NOT_NULL)
    (stringBuffer.append (. (EntryData.getInstance) LASTMODIFIED))
    (stringBuffer.append (. (EntryData.getInstance) TIMECREATED))
    (stringBuffer.append self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
    (stringBuffer.append self.sqlStrings.PRIMARY_KEY)
    (stringBuffer.append transformInfoData.NAME)
    (stringBuffer.append self.sqlStrings.END)
    (return (str stringBuffer)))
  (defn createTable [self]
    (return (java_super_call (super) "createTable" (self.createTableStatement))))
  (defn update [self #^ HashMap updatedValues]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (java_super_call (super) "updateWhere" (. (TransformInfoData.getInstance) NAME) (updatedValues.get (. (TransformInfoData.getInstance) NAME)) updatedValues)
    None)
  (defn dropTable [self]
    (return (java_super_call (super) "dropTable"))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.init.db.UserDbInitInfo import UserDbInitInfo
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.crypt.Encoder import Encoder
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory import ServiceClientInformationInterfaceFactory
; from org.allbinary.logic.visual.transform.info.TransformInfoData import TransformInfoData
; from org.allbinary.logic.visual.transform.info.TransformInfoFactoryInterface import TransformInfoFactoryInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactoryBase import TransformInfoObjectConfigAndManipulatorFactoryBase
; from org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGeneratorFactoryInterface import TransformInfoObjectConfigGeneratorFactoryInterface
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

