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
; package taghelpers.transform.info
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import admin.taghelpers.ModifyTable [ModifyTable])
(defclass [java_inherited_overloads] TransformInfoRequestHelper [ModifyTable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "transformInfoInterface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "transformInfoInterface" (vars self))
      (setv self.transformInfoInterface None))
    None)
  (defn __init__ [self propertiesHashMap pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreNoManipulation [TransformInfoHttpStoreNoManipulation])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.transformInfoInterface (TransformInfoHttpStoreNoManipulation propertiesHashMap pageContext))
    None)
  (defn update [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder [TransformInfoEntityBuilder])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Updated Successfully")
      (setv hashMapData (self.transformInfoInterface.toHashMap))
      (. (TransformInfoEntityBuilder.getInstance) (update hashMapData))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "update()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to update storefronts table")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "update()" e))
        (return error)))
    None)
  (defn insert [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder [TransformInfoEntityBuilder])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Added TransformInfo Successfully")
      (setv values (self.transformInfoInterface.toVector))
      (. (TransformInfoEntityBuilder.getInstance) (insert values))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "insert()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to add storefronts table")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "insert()" e))
        (return error)))
    None)
  (defn delete [self]
    (import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder [TransformInfoEntityBuilder])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv success "Delete Successfully")
      (. (TransformInfoEntityBuilder.getInstance) (delete (self.transformInfoInterface.getKey)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGS))
        (self.logUtil.putF success self "delete()"))
      (return success)
      (except [e Exception]
        (setv error "Failed to delete storefronts table")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "delete()" e))
        (return error)))
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder import TransformInfoEntityBuilder
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface import TransformInfoHttpInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreNoManipulation import TransformInfoHttpStoreNoManipulation
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

