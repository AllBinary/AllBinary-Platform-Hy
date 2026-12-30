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
; package org.allbinary.business.category
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import threading)
(import org.allbinary.business.category.CategoryInterface [CategoryInterface])
(defclass Category [CategoryInterface]
  (setv #^ str NOT_ROOT "This is not the root so it has no file path.")
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "categoryHierarchyInterface" (vars self))
      (setv self.categoryHierarchyInterface None))
    (when (not-in "categoryPropertiesInterface" (vars self))
      (setv self.categoryPropertiesInterface None))
    (setv self.childCategoryVector (BasicArrayListD))
    (setv self.typeVector (BasicArrayListD))
    (setv self.PROPERTIES (int 1))
    (setv self.CATEGORY (int 0))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 2)
        (__class__._constructor2 self #* args)
      (= (len args) 3)
        (__class__._constructor3 self #* args))
    None)
  (defn _constructor1 [self #^ CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface]
    (import org.allbinary.business.category.hierarchy.CategoryHierarchy [CategoryHierarchy])
    (import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface [CategoryHierarchyInterface])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
      (self.logUtil.putF self.commonStrings.CONSTRUCTOR self "Category(CategoryPropertiesFactoryInterface)"))
    (setv self.categoryPropertiesInterface (categoryPropertiesFactoryInterface.getInstance))
    (setv self.categoryHierarchyInterface (CategoryHierarchy self self))
    (self.log)
    None)
  (defn _constructor2 [self #^ CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface #^ int level]
    (import org.allbinary.business.category.hierarchy.CategoryHierarchy [CategoryHierarchy])
    (import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface [CategoryHierarchyInterface])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (__class__._init_fields self)
    (setv self.categoryPropertiesInterface (categoryPropertiesFactoryInterface.getInstance))
    (setv self.categoryHierarchyInterface (CategoryHierarchy self self level))
    (self.log)
    None)
  (defn _constructor3 [self #^ CategoryInterface rootCategoryInterface #^ CategoryInterface parentCategoryInterface #^ CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface]
    (import org.allbinary.business.category.hierarchy.CategoryHierarchy [CategoryHierarchy])
    (import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface [CategoryHierarchyInterface])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.allbinary.business.category.properties.CategoryPropertiesInterface [CategoryPropertiesInterface])
    (__class__._init_fields self)
    (setv self.categoryPropertiesInterface (categoryPropertiesFactoryInterface.getInstance))
    (setv self.categoryHierarchyInterface (CategoryHierarchy rootCategoryInterface parentCategoryInterface))
    (self.log)
    None)
  (defn getKey [self]
    (return (self.categoryPropertiesInterface.getKey)))
  (defn getRootFilePath [self]
    (import org.allbinary.business.category.properties.root.RootCategoryPropertiesInterface [RootCategoryPropertiesInterface])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv rootAbPath (AbPath Category.NOT_ROOT (. (StringUtil.getInstance) EMPTY_STRING)))
    (setv categoryInterface (self.categoryHierarchyInterface.getRoot))
    (when (java_predicate (categoryInterface.getProperties) "isRoot")
      (setv rootCategoryPropertiesInterface (categoryInterface.getProperties))
      (setv rootAbPath (rootCategoryPropertiesInterface.getRootFilePath)))
    (return rootAbPath))
  (defn getFilePath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return (AbPath (+ (if (is-not (setx _js (str (self.getRootFilePath))) None) _js "null") (if (is-not (setx _js (str (. (self.getProperties) (getPath (self.getHierarchy))))) None) _js "null")) (. (self.getProperties) (getFileName)))))
  (defn getWebAppPath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (setv categoryInterface (self.categoryHierarchyInterface.getRoot))
    (return (. (categoryInterface.getProperties) (getWebAppPath))))
  (defn getPath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return (self.categoryPropertiesInterface.getPath self.categoryHierarchyInterface)))
  (defn addChildProperty [self #^ CategoryPropertiesInterface categoryPropertiesInterface]
    (import org.allbinary.business.category.properties.CategoryPropertiesInterface [CategoryPropertiesInterface])
    (with [(java_monitor self.lockObject)]
      (self.typeVector.add self.PROPERTIES)
      (return (self.childCategoryVector.add categoryPropertiesInterface)))
    None)
  (defn addChild [self #^ CategoryInterface categoryInterface]
    (import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface [CategoryHierarchyInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (with [(java_monitor self.lockObject)]
      (self.removeDuplicateChild categoryInterface)
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
        (self.logUtil.putF "adding" self "addChild"))
      (setv childCategoryHierarchyInterface (categoryInterface.getHierarchy))
      (childCategoryHierarchyInterface.setParent self)
      (childCategoryHierarchyInterface.setRoot (. (self.getHierarchy) (getRoot)))
      (categoryInterface.setHierarchy childCategoryHierarchyInterface)
      (self.typeVector.add self.CATEGORY)
      (return (self.childCategoryVector.add categoryInterface)))
    None)
  (defn getChildNodes [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.childCategoryVector))
  (defn removeChild [self #^ CategoryInterface categoryInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (with [(java_monitor self.lockObject)]
      (setv removalVector (BasicArrayListD))
      (setv bool_return False)
      (setv size (self.childCategoryVector.size))
      (for [index (range 0 size)]
        (when (= self.CATEGORY (self.typeVector.get index))
          (setv anyType (self.childCategoryVector.get index))
          (setv currentCategoryInterface anyType)
          (when (= (java_compare_to (. (currentCategoryInterface.getProperties) (getValue)) (. (categoryInterface.getProperties) (getValue))) 0)
            (removalVector.add currentCategoryInterface)
            (setv bool_return True))))
      (self.removal removalVector)
      (return bool_return))
    None)
  (defn removal [self #^ BasicArrayList removalVector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv removalSize (removalVector.size))
    (for [index (range 0 removalSize)]
      (setv anyType (removalVector.get index))
      (setv objectIndex (self.childCategoryVector.indexOf anyType))
      (self.typeVector.remove objectIndex)
      (self.childCategoryVector.remove objectIndex))
    None)
  (defn removeDuplicateChild [self #^ CategoryInterface categoryInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.category.properties.CategoryPropertiesInterface [CategoryPropertiesInterface])
    (with [(java_monitor self.lockObject)]
      (setv removalVector (BasicArrayListD))
      (setv bool_return False)
      (setv size (self.childCategoryVector.size))
      (for [index (range 0 size)]
        (setv anyType (self.childCategoryVector.get index))
        (cond
          (= self.PROPERTIES (self.typeVector.get index))
            (do
              (setv categoryPropertiesInterface anyType)
              (when (= (java_compare_to (. (categoryInterface.getProperties) (getValue)) (categoryPropertiesInterface.getValue)) 0)
                (removalVector.add categoryPropertiesInterface)
                (setv bool_return True)
                (break)))
          (= self.CATEGORY (self.typeVector.get index))
            (do
              (setv existingCategoryInterface anyType)
              (setv categoryPropertiesInterface (existingCategoryInterface.getProperties))
              (when (= (java_compare_to (. (categoryInterface.getProperties) (getValue)) (categoryPropertiesInterface.getValue)) 0)
                (removalVector.add existingCategoryInterface)
                (setv bool_return True)
                (break)))))
      (self.removal removalVector)
      (return bool_return))
    None)
  (defn isLeaf [self]
    (when (is self.childCategoryVector None)
      (raise (Exception "Category Error")))
    (if (= (self.childCategoryVector.size) 0)
      (return True)
      (return False))
    None)
  (defn getProperties [self]
    (import org.allbinary.business.category.properties.CategoryPropertiesInterface [CategoryPropertiesInterface])
    (return self.categoryPropertiesInterface))
  (defn setProperties [self #^ CategoryPropertiesInterface categoryPropertiesInterface]
    (import org.allbinary.business.category.properties.CategoryPropertiesInterface [CategoryPropertiesInterface])
    (setv self.categoryPropertiesInterface categoryPropertiesInterface)
    None)
  (defn getHierarchy [self]
    (import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface [CategoryHierarchyInterface])
    (return self.categoryHierarchyInterface))
  (defn setHierarchy [self #^ CategoryHierarchyInterface categoryHierarchyInterface]
    (import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface [CategoryHierarchyInterface])
    (setv self.categoryHierarchyInterface categoryHierarchyInterface)
    None)
  (defn isValid [self]
    (import org.allbinary.business.category.properties.CategoryPropertiesInterface [CategoryPropertiesInterface])
    (with [(java_monitor self.lockObject)]
      (when (not (java_predicate self.categoryPropertiesInterface "isValid"))
        (return False))
      (setv size (self.childCategoryVector.size))
      (for [index (range 0 size)]
        (setv anyType (self.childCategoryVector.get index))
        (cond
          (= self.PROPERTIES (self.typeVector.get index))
            (do
              (setv categoryPropertiesInterface anyType)
              (when (not (java_predicate categoryPropertiesInterface "isValid"))
                (return False)))
          (= self.CATEGORY (self.typeVector.get index))
            (do
              (setv categoryInterface anyType)
              (when (not (java_predicate categoryInterface "isValid"))
                (return False)))))
      (return True))
    None)
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self #^ Document document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn validationInfo [self]
    (return None))
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (setv categoryHashMap (self.categoryPropertiesInterface.toHashMap))
    (return categoryHashMap))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv categoryVector (self.categoryPropertiesInterface.toVector))
    (categoryVector.add self.childCategoryVector)
    (return categoryVector))
  (defn log [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "Category Name: ")
      (stringBuffer.append (self.categoryPropertiesInterface.getValue))
      (stringBuffer.append "\nPath = ")
      (stringBuffer.append (str (self.getPath)))
      (stringBuffer.append "\nFile Path: ")
      (stringBuffer.append (str (self.getFilePath)))
      (self.logUtil.putF (str stringBuffer) self "log()"))
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.category.hierarchy.CategoryHierarchy import CategoryHierarchy
; from org.allbinary.business.category.hierarchy.CategoryHierarchyInterface import CategoryHierarchyInterface
; from org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface import CategoryPropertiesFactoryInterface
; from org.allbinary.business.category.properties.CategoryPropertiesInterface import CategoryPropertiesInterface
; from org.allbinary.business.category.properties.root.RootCategoryPropertiesInterface import RootCategoryPropertiesInterface
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from org.allbinary.thread.SynchObject import SynchObject

