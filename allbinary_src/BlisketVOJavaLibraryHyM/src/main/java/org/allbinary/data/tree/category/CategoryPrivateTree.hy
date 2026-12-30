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
; package org.allbinary.data.tree.category
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(defclass CategoryPrivateTree []
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "categoryFactoryInterface" (vars self))
      (setv self.categoryFactoryInterface None))
    None)
  (defn __init__ [self #^ CategoryFactoryInterface categoryFactoryInterface]
    (import org.allbinary.business.category.CategoryFactoryInterface [CategoryFactoryInterface])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
      (setv commonStrings (CommonStrings.getInstance))
      (self.logUtil.putF commonStrings.START self "CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)"))
    (setv self.categoryFactoryInterface categoryFactoryInterface)
    None)
  (defn save [self #^ CategoryInterface categoryInterface]
    (import org.allbinary.business.category.CategoryComponent [CategoryComponent])
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.logic.control.crypt.file.CryptFileWriter [CryptFileWriter])
    (import org.w3c.dom.Document [Document])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (with [(java_monitor self.lockObject)]
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF (+ "Saving Category File: " (java_str (categoryInterface.getFilePath))) self "save()"))
      (setv document (. (CategoryComponent categoryInterface) (toXmlDoc)))
      (setv cryptFileWriter (CryptFileWriter (. (CategoryData.getInstance) UNCRYPTED_EXTENSION) (. (CategoryData.getInstance) ENCRYPTED_EXTENSION)))
      (cryptFileWriter.write (categoryInterface.getFilePath) document)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
        (self.logUtil.putF "end" self "save()")))
    None)
  (defn delete [self #^ CategoryInterface categoryInterface]
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (with [(java_monitor self.lockObject)]
      (if (java_predicate categoryInterface "isLeaf")
        (do
          (setv categoryFile (AbFile.createAbFileFromAbPath (categoryInterface.getFilePath)))
          (when (categoryFile.delete)
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
              (self.logUtil.putF (+ "Removed: " (java_str (categoryInterface.getFilePath))) self "delete(CategoryInterface)"))))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.putF "Not a leaf unable to remove" self "delete(CategoryInterface)"))))
    None))

; from org.allbinary.business.category.CategoryComponent import CategoryComponent
; from org.allbinary.business.category.CategoryData import CategoryData
; from org.allbinary.business.category.CategoryFactoryInterface import CategoryFactoryInterface
; from org.allbinary.business.category.CategoryInterface import CategoryInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.crypt.file.CryptFileWriter import CryptFileWriter
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from org.allbinary.thread.SynchObject import SynchObject

