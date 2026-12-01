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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import threading)
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.category.CategoryModifierTree [CategoryModifierTree])
(import org.allbinary.data.tree.category.CategoryLoaderInterface [CategoryLoaderInterface])
(defclass [java_inherited_overloads] CategoryLoader [#* (java_bases CategoryModifierTree CategoryLoaderInterface)]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self categoryFactoryInterface]
    (__class__._java_defaults self)
    (import org.allbinary.business.category.CategoryFactoryInterface [CategoryFactoryInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__ categoryFactoryInterface))
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
      (self.logUtil.putF self.commonStrings.START self "CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)"))
    None)
  (defn getDoc [self categoryInterface]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_getDoc_unlocked") (__get__ self __class__)) categoryInterface)))
    None)
  (defn _getDoc_unlocked [self categoryInterface]
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.logic.control.crypt.file.CryptFileReader [CryptFileReader])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.w3c.dom.Document [Document])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (if (is-not (. (categoryInterface.getProperties) (getPath (categoryInterface.getHierarchy))) None)
        (do
          (when (= (. (categoryInterface.getHierarchy) (getLevel)) 1)
            (setv rootAbFile (AbFile.createAbFileFromAbPath (categoryInterface.getRootFilePath)))
            (when (not (java_predicate rootAbFile "isDirectory"))
              (rootAbFile.mkdirs)
              (when (not (java_predicate rootAbFile "isDirectory"))
                (raise (Exception "Could Not Create Directory")))
              (self.save categoryInterface)))
          (setv fileAbPath (categoryInterface.getFilePath))
          (setv cryptFileReader (CryptFileReader (. (CategoryData.getInstance) UNCRYPTED_EXTENSION) (. (CategoryData.getInstance) ENCRYPTED_EXTENSION)))
          (setv document (DomDocumentHelper.create (cryptFileReader.get fileAbPath)))
          (return document))
        (raise (Exception "Null Category")))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (try
            (categoryInterface.log)
            (except [e2 Exception]
              (self.logUtil.put "Could Not Log Category" self "getDoc" e)))
          (self.logUtil.put self.commonStrings.FAILURE self "getDoc" e))
        (return None)))
    None)
  (defn get_j1_1 [self categoryInterface]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_get_j1_1_unlocked") (__get__ self __class__)) categoryInterface)))
    None)
  (defn _get_j1_1_unlocked [self categoryInterface]
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv document (self.getDoc categoryInterface))
      (setv categoryNode (DomSearchHelper.getNode (. (CategoryData.getInstance) NAME) (document.getChildNodes)))
      (return (self.addProperties categoryInterface (categoryNode.getChildNodes)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.commonStrings.GET e))
        (return None)))
    None)
  (defn get_j1_2 [self document]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_get_j1_2_unlocked") (__get__ self __class__)) document)))
    None)
  (defn _get_j1_2_unlocked [self document]
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv categoryNode (DomSearchHelper.getNode (. (CategoryData.getInstance) NAME) (document.getChildNodes)))
      (setv loadedCategoryInterface (self.categoryFactoryInterface.getRootInstanceFromNode categoryNode))
      (return (self.addProperties loadedCategoryInterface (categoryNode.getChildNodes)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.commonStrings.GET e))
        (return None)))
    None)
  (defn get [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "CategoryInterface")))))
      (return ((. (get __class__.__dict__ "get_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "get_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "get_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (get #* args))))
  (defn getAll_j1_1 [self categoryInterface]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_getAll_j1_1_unlocked") (__get__ self __class__)) categoryInterface)))
    None)
  (defn _getAll_j1_1_unlocked [self categoryInterface]
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.w3c.dom.Document [Document])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv document (self.getDoc categoryInterface))
      (return (self.getAll document))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.commonStrings.GET e))
        (return None)))
    None)
  (defn getAll_j1_2 [self document]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_getAll_j1_2_unlocked") (__get__ self __class__)) document)))
    None)
  (defn _getAll_j1_2_unlocked [self document]
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv categoryNode (DomSearchHelper.getNode (. (CategoryData.getInstance) NAME) (document.getChildNodes)))
      (setv loadedCategoryInterface (self.categoryFactoryInterface.getRootInstanceFromNode categoryNode))
      (return (self.addProperties loadedCategoryInterface (categoryNode.getChildNodes)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.commonStrings.GET e))
        (return None)))
    None)
  (defn getAll_j2 [self parentCategoryInterface categoryNodeList]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_getAll_j2_unlocked") (__get__ self __class__)) parentCategoryInterface categoryNodeList)))
    None)
  (defn _getAll_j2_unlocked [self parentCategoryInterface categoryNodeList]
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (is-not categoryNodeList None)
        (for [index (range 0 (categoryNodeList.getLength))]
          (setv categoryNode (categoryNodeList.item index))
          (when (and (is-not categoryNode None) (= (. (categoryNode.getNodeName) (compareTo (. (CategoryData.getInstance) NAME))) 0))
            (setv categoryInterface (self.categoryFactoryInterface.getInstance (. (parentCategoryInterface.getHierarchy) (getRoot)) parentCategoryInterface categoryNode))
            (parentCategoryInterface.addChild categoryInterface))))
      (return parentCategoryInterface)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.commonStrings.GET e))
        (return None)))
    None)
  (defn getAll [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "CategoryInterface")))))
      (return ((. (get __class__.__dict__ "getAll_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "getAll_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "getAll_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getAll #* args))))
  (defn addProperties [self loadedCategoryInterface categoryNodeList]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_addProperties_unlocked") (__get__ self __class__)) loadedCategoryInterface categoryNodeList)))
    None)
  (defn _addProperties_unlocked [self loadedCategoryInterface categoryNodeList]
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.business.category.properties.CategoryProperties [CategoryProperties])
    (import org.allbinary.business.category.properties.CategoryPropertiesInterface [CategoryPropertiesInterface])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (is-not categoryNodeList None)
        (for [index (range 0 (categoryNodeList.getLength))]
          (setv categoryNode (categoryNodeList.item index))
          (when (and (is-not categoryNode None) (= (. (categoryNode.getNodeName) (compareTo (. (CategoryData.getInstance) NAME))) 0))
            (setv categoryPropertiesInterface (CategoryProperties categoryNode))
            (loadedCategoryInterface.addChildProperty categoryPropertiesInterface))))
      (return loadedCategoryInterface)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLLOGGING))
          (self.logUtil.put self.commonStrings.FAILURE self self.commonStrings.GET e))
        (return None)))
    None))

; from org.allbinary.business.category.CategoryData import CategoryData
; from org.allbinary.business.category.CategoryFactoryInterface import CategoryFactoryInterface
; from org.allbinary.business.category.CategoryInterface import CategoryInterface
; from org.allbinary.business.category.properties.CategoryProperties import CategoryProperties
; from org.allbinary.business.category.properties.CategoryPropertiesInterface import CategoryPropertiesInterface
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.crypt.file.CryptFileReader import CryptFileReader
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

