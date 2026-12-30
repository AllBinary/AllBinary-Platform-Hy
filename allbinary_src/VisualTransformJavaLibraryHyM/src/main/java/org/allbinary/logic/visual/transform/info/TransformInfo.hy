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
; package org.allbinary.logic.visual.transform.info
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import datetime)
(import java.util.Calendar [Calendar])
(import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
(defclass TransformInfo [TransformInfoInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory [ServiceClientInformationInterfaceFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
    (setv self.isChild_field False)
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "storeName" (vars self))
      (setv self.storeName None))
    (when (not-in "objectFileName" (vars self))
      (setv self.objectFileName None))
    (when (not-in "anyType" (vars self))
      (setv self.anyType None))
    (when (not-in "objectConfigFileName" (vars self))
      (setv self.objectConfigFileName None))
    (when (not-in "objectConfigInterface" (vars self))
      (setv self.objectConfigInterface None))
    (when (not-in "template" (vars self))
      (setv self.template None))
    (when (not-in "templateFileName" (vars self))
      (setv self.templateFileName None))
    (when (not-in "dataFileName" (vars self))
      (setv self.dataFileName None))
    (setv self.data (. (StringUtil.getInstance) EMPTY_STRING))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 5)
        (__class__._constructor5 self #* args))
    None)
  (defn _constructor0 [self]
    (__class__._init_fields self)
    None)
  (defn _constructor1 [self #^ str name]
    (__class__._init_fields self)
    (self.setName name)
    None)
  (defn _constructor5 [self #^ str name #^ str objectFileName #^ str objectConfigFileName #^ str templateFileName #^ str dataFileName]
    (__class__._init_fields self)
    (self.setName name)
    (self.setObjectFile objectFileName)
    (self.setObjectConfigFile objectConfigFileName)
    (self.setTemplateFile templateFileName)
    (self.setDataFile dataFileName)
    None)
  (defn override [self #^ HashMap hashMap]
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS [FREEBLISKET_PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.control.crypt.file.CryptFileReader [CryptFileReader])
    (import org.allbinary.logic.io.OutputTypeData [OutputTypeData])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.visual.transform.info.data.TransformInfoDataData [TransformInfoDataData])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig [TransformInfoObjectConfig])
    (import org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData [TransformInfoTemplateData])
    (import org.allbinary.logic.visual.transform.info.viewObject.TransformInfoObjectData [TransformInfoObjectData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv transformInfoData (TransformInfoData.getInstance))
    (setv stringValidationUtil (StringValidationUtil.getInstance))
    (setv aName (hashMap.get transformInfoData.NAME))
    (when (not (stringValidationUtil.isEmpty aName))
      (setv self.name aName))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "TransformInfo properties overridden for: ")
      (stringBuffer.append (self.getName))
      (stringBuffer.append "\n properties: ")
      (stringBuffer.append (str hashMap))
      (self.logUtil.putF (str stringBuffer) self "override(HashMap hashMap)"))
    (setv aStoreName (hashMap.get (. (StoreFrontData.getInstance) NAME)))
    (when (not (stringValidationUtil.isEmpty aStoreName))
      (setv self.storeName aStoreName))
    (setv aObjectFileName (hashMap.get transformInfoData.OBJECTFILENAME))
    (when (not (stringValidationUtil.isEmpty aObjectFileName))
      (setv self.objectFileName aObjectFileName))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (URLGLOBALS.getMainPath))
    (stringBuffer.append (. (FREEBLISKET_PATH_GLOBALS.getInstance) XSLPATH))
    (stringBuffer.append self.storeName)
    (stringBuffer.append (. (AbPathData.getInstance) SEPARATOR))
    (setv fileAbPath (AbPath (str stringBuffer) (. (StringUtil.getInstance) EMPTY_STRING)))
    (setv aObject (hashMap.get transformInfoData.OBJECT))
    (when (not (stringValidationUtil.isEmpty aObject))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "TransformInfo override view Object for: " (if (is-not (setx _js (self.getName)) None) _js "null")) self "override(HashMap hashMap)"))
      (setv fileDataString (. (CryptFileReader (. (TransformInfoObjectData.getInstance) UNCRYPTED_EXTENSION) (. (TransformInfoObjectData.getInstance) ENCRYPTED_EXTENSION)) (get (AbPath (str fileAbPath) aObject))))
      (when (is-not fileDataString None)
        (setv self.anyType fileDataString)))
    (when (not (stringValidationUtil.isEmpty (hashMap.get transformInfoData.OBJECTCONFIG)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "TransformInfo override ObjectConfig for: " (if (is-not (setx _js (self.getName)) None) _js "null")) self "override(HashMap hashMap)"))
      (self.setObjectConfig (hashMap.get transformInfoData.OBJECTCONFIG)))
    (setv objectConfigFileName (hashMap.get transformInfoData.OBJECTCONFIGFILENAME))
    (when (not (stringValidationUtil.isEmpty objectConfigFileName))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "TransformInfo override ObjectConfig File for: " (if (is-not (setx _js (self.getName)) None) _js "null")) self "override(HashMap hashMap)"))
      (self.setObjectConfigFile objectConfigFileName))
    (setv type_ (hashMap.get (. (OutputTypeData.getInstance) NAME)))
    (when (not (stringValidationUtil.isEmpty type_))
      (when (is (self.getObjectConfigInterface) None)
        (self.setObjectConfigInterface (TransformInfoObjectConfig self)))
      (. (self.getObjectConfigInterface) (setOutputTypeName type_)))
    (setv aTemplateFileName (hashMap.get transformInfoData.TEMPLATEFILENAME))
    (when (not (stringValidationUtil.isEmpty aTemplateFileName))
      (setv self.templateFileName aTemplateFileName))
    (setv aTemplate (hashMap.get transformInfoData.TEMPLATE))
    (when (not (stringValidationUtil.isEmpty aTemplate))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "TransformInfo override Template for: " (if (is-not (setx _js (self.getName)) None) _js "null")) self "override(HashMap hashMap)"))
      (setv fileDataString (. (CryptFileReader (. (TransformInfoTemplateData.getInstance) UNCRYPTED_EXTENSION) (. (TransformInfoTemplateData.getInstance) ENCRYPTED_EXTENSION)) (get (AbPath (str fileAbPath) aTemplate))))
      (when (not (stringValidationUtil.isEmpty fileDataString))
        (setv self.template fileDataString)))
    (setv aDataFileName (hashMap.get transformInfoData.DATAFILENAME))
    (when (not (stringValidationUtil.isEmpty aDataFileName))
      (setv self.dataFileName aDataFileName))
    (setv aData (hashMap.get transformInfoData.DATA))
    (when (not (stringValidationUtil.isEmpty aData))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "TransformInfo override Data for: " (if (is-not (setx _js (self.getName)) None) _js "null")) self "override(HashMap hashMap)"))
      (setv fileDataString (. (CryptFileReader (. (TransformInfoDataData.getInstance) UNCRYPTED_EXTENSION) (. (TransformInfoDataData.getInstance) ENCRYPTED_EXTENSION)) (get (AbPath (str fileAbPath) aData))))
      (when (not (stringValidationUtil.isEmpty fileDataString))
        (setv self.data fileDataString)))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "Name: ")
      (stringBuffer.append aName)
      (stringBuffer.append "\nTemp Object File: ")
      (stringBuffer.append aObject)
      (stringBuffer.append "\nTemp Object Config File: ")
      (stringBuffer.append (str (self.getObjectConfigFilePath)))
      (stringBuffer.append "\nTemp Template File: ")
      (stringBuffer.append aTemplate)
      (stringBuffer.append "\nTemp Data File: ")
      (stringBuffer.append aData)
      (stringBuffer.append "\nStore Name: ")
      (stringBuffer.append aStoreName)
      (stringBuffer.append "\nObjectFile: ")
      (stringBuffer.append (self.getObjectFile))
      (stringBuffer.append "->TransformInfo")
      (self.logUtil.putF (str stringBuffer) self "TransformInfoInterface(HashMap)"))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORY))
      (self.logUtil.putF (self.log) self "override"))
    None)
  (defn log [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "Name: ")
    (stringBuffer.append self.name)
    (stringBuffer.append "\nObject File: ")
    (stringBuffer.append self.objectFileName)
    (stringBuffer.append "\nObject Config File Path: ")
    (stringBuffer.append (self.getObjectConfigFile))
    (stringBuffer.append "\nTemplate File: ")
    (stringBuffer.append self.templateFileName)
    (stringBuffer.append "\nData File: ")
    (stringBuffer.append self.dataFileName)
    (stringBuffer.append "\nStore Name: ")
    (stringBuffer.append self.storeName)
    (stringBuffer.append (. (CommonSeps.getInstance) NEW_LINE))
    (stringBuffer.append (self.getObjectFile))
    (stringBuffer.append "->TransformInfo")
    (stringBuffer.append "TransformInfoInterface(HashMap)")
    (return (str stringBuffer)))
  (defn setName [self #^ str value]
    (setv self.name value)
    None)
  (defn setStoreName [self #^ str value]
    (setv self.storeName value)
    None)
  (defn getStoreName [self]
    (return self.storeName))
  (defn setObject [self #^ object anyType]
    (setv self.anyType anyType)
    None)
  (defn setObjectFile [self #^ str value]
    (setv self.objectFileName value)
    None)
  (defn setTemplate [self #^ str value]
    (setv self.template value)
    None)
  (defn setTemplateFile [self #^ str value]
    (setv self.templateFileName value)
    None)
  (defn setObjectConfigFileName [self #^ str value]
    (setv self.objectConfigFileName value)
    None)
  (defn setObjectConfigFile [self #^ str value]
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory [TransformInfoObjectConfigAndManipulatorFactory])
    (setv self.objectConfigFileName value)
    (self.setObjectConfigInterface (. (TransformInfoObjectConfigAndManipulatorFactory.getInstance) (getInstance self.abeClientInformation self (self.getObjectConfigFilePath))))
    None)
  (defn setObjectConfig [self #^ str value]
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory [TransformInfoObjectConfigAndManipulatorFactory])
    (import org.w3c.dom.Document [Document])
    (setv document ((getattr DomDocumentHelper "create_j1_2" DomDocumentHelper.create) value))
    (self.setObjectConfigInterface (. (TransformInfoObjectConfigAndManipulatorFactory.getInstance) (getInstance self.abeClientInformation self document)))
    None)
  (defn setDataFile [self #^ str value]
    (setv self.dataFileName value)
    None)
  (defn setData [self #^ str value]
    (setv self.data value)
    None)
  (defn getName [self]
    (return self.name))
  (defn getObject [self]
    (return self.anyType))
  (defn getObjectFile [self]
    (return self.objectFileName))
  (defn getTemplate [self]
    (return self.template))
  (defn getTemplateFile [self]
    (return self.templateFileName))
  (defn getTemplateFilePath [self]
    (import org.allbinary.logic.io.path.AbFilePath [AbFilePath])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return (AbFilePath (self.getTemplateFile))))
  (defn getObjectConfigFilePath [self]
    (import org.allbinary.logic.io.path.AbFilePath [AbFilePath])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return (AbFilePath (self.getObjectConfigFile))))
  (defn getDataFilePath [self]
    (import org.allbinary.logic.io.path.AbFilePath [AbFilePath])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return (AbFilePath (self.getDataFile))))
  (defn getObjectConfigFile [self]
    (return self.objectConfigFileName))
  (defn getData [self]
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.allbinary.logic.control.crypt.file.CryptFileReader [CryptFileReader])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.visual.transform.info.data.TransformInfoDataData [TransformInfoDataData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv stringValidationUtil (StringValidationUtil.getInstance))
    (setv dataFileString (self.getDataFile))
    (when (not (stringValidationUtil.isEmpty dataFileString))
      (try
        (setv fileData (. (CryptFileReader (. (TransformInfoDataData.getInstance) UNCRYPTED_EXTENSION) (. (TransformInfoDataData.getInstance) ENCRYPTED_EXTENSION)) (get (self.getDataFilePath))))
        (when (not (stringValidationUtil.isEmpty self.data))
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
            (self.logUtil.putF (+ "Data File overriding existing data: " (java_str (self.getDataFilePath))) self "getData()")))
        (setv self.data fileData)
        (except [e Exception]
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
            (self.logUtil.put (+ "Could Not Load Data from: " (if (is-not (setx _js (self.getDataFile)) None) _js "null")) self "getData()" e)))))
    (try
      (if (not (stringValidationUtil.isEmpty self.data))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.putF (+ "Data: " (if (is-not (setx _js (XmlDocumentHelper.toString ((getattr DomDocumentHelper "create_j1_2" DomDocumentHelper.create) self.data))) None) _js "null")) self "getData()"))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Name: ")
          (stringBuffer.append self.name)
          (stringBuffer.append "\nEmpty Data For: ")
          (stringBuffer.append dataFileString)
          (stringBuffer.append "\nPath: ")
          (stringBuffer.append (. (self.getDataFilePath) (toFileSystemString)))
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
            (self.logUtil.putF (str stringBuffer) self "getData()"))))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.put (+ "Could Not Preview Data: " (if (is-not self.data None) self.data "null")) self "getData()" e))))
    (return self.data))
  (defn getDataDocument [self]
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.w3c.dom.Document [Document])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv localData (self.getData))
    (setv stringValidationUtil (StringValidationUtil.getInstance))
    (if (stringValidationUtil.isEmpty localData)
      (do
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
          (self.logUtil.putF "No Data So Creating New Document" self "getDataDocument()"))
        (return (DomDocumentHelper.create)))
      (do
        (setv document ((getattr DomDocumentHelper "create_j1_2" DomDocumentHelper.create) localData))
        (return document)))
    None)
  (defn getDataFile [self]
    (return self.dataFileName))
  (defn toHashMap [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.control.crypt.Encoder [Encoder])
    (setv transformInfoData (TransformInfoData.getInstance))
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put transformInfoData.NAME self.name)
    (hashMap.put (. (StoreFrontData.getInstance) NAME) self.storeName)
    (hashMap.put transformInfoData.OBJECTFILENAME self.objectFileName)
    (hashMap.put transformInfoData.OBJECT self.anyType)
    (hashMap.put transformInfoData.OBJECTCONFIGFILENAME (self.getObjectConfigFile))
    (hashMap.put transformInfoData.OBJECTCONFIG (Encoder.encode (java_get_bytes (str (self.getObjectConfigInterface)))))
    (hashMap.put transformInfoData.TEMPLATEFILENAME self.templateFileName)
    (hashMap.put transformInfoData.TEMPLATE self.template)
    (hashMap.put transformInfoData.DATAFILENAME self.dataFileName)
    (hashMap.put transformInfoData.DATA (Encoder.encode (java_get_bytes self.data)))
    (setv calendar (Calendar.getInstance))
    (setv time (java_new_string (str (int (calendar.getTimeInMillis)))))
    (hashMap.put (. (EntryData.getInstance) LASTMODIFIED) time)
    (return hashMap))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.control.crypt.Encoder [Encoder])
    (setv vector (BasicArrayListD))
    (vector.add self.name)
    (vector.add self.storeName)
    (vector.add self.objectFileName)
    (vector.add self.anyType)
    (vector.add (self.getObjectConfigFile))
    (vector.add (Encoder.encode (java_get_bytes (str (self.getObjectConfigInterface)))))
    (vector.add self.templateFileName)
    (vector.add self.template)
    (vector.add self.dataFileName)
    (vector.add (Encoder.encode (java_get_bytes self.data)))
    (setv calendar (Calendar.getInstance))
    (setv time (java_new_string (str (int (calendar.getTimeInMillis)))))
    (vector.add time)
    (vector.add time)
    (return vector))
  (defn getKey [self]
    (return (self.getName)))
  (defn setChild [self]
    (setv self.isChild_field True)
    None)
  (defn isChild [self]
    (return self.isChild_field))
  (defn getObjectConfigInterface [self]
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface [TransformInfoObjectConfigInterface])
    (return self.objectConfigInterface))
  (defn setObjectConfigInterface [self #^ TransformInfoObjectConfigInterface objectConfigInterface]
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface [TransformInfoObjectConfigInterface])
    (setv self.objectConfigInterface objectConfigInterface)
    None))

; from java.util.Calendar import Calendar
; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.allbinary.globals.FREEBLISKET_PATH_GLOBALS import FREEBLISKET_PATH_GLOBALS
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.crypt.Encoder import Encoder
; from org.allbinary.logic.control.crypt.file.CryptFileReader import CryptFileReader
; from org.allbinary.logic.io.OutputTypeData import OutputTypeData
; from org.allbinary.logic.io.path.AbFilePath import AbFilePath
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory import ServiceClientInformationInterfaceFactory
; from org.allbinary.logic.visual.transform.info.data.TransformInfoDataData import TransformInfoDataData
; from org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig import TransformInfoObjectConfig
; from org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory import TransformInfoObjectConfigAndManipulatorFactory
; from org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface import TransformInfoObjectConfigInterface
; from org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData import TransformInfoTemplateData
; from org.allbinary.logic.visual.transform.info.viewObject.TransformInfoObjectData import TransformInfoObjectData
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

