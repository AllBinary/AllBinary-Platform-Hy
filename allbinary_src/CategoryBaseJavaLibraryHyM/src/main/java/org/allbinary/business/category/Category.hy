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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import threading)
(import org.allbinary.business.category.CategoryInterface [CategoryInterface])
(defclass Category [CategoryInterface]
  (setv #^ str NOT_ROOT "This is not the root so it has no file path.")
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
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
  (defn _constructor1 [self categoryPropertiesFactoryInterface]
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
  (defn _constructor2 [self categoryPropertiesFactoryInterface level]
    (import org.allbinary.business.category.hierarchy.CategoryHierarchy [CategoryHierarchy])
    (import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface [CategoryHierarchyInterface])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (__class__._init_fields self)
    (setv self.categoryPropertiesInterface (categoryPropertiesFactoryInterface.getInstance))
    (setv self.categoryHierarchyInterface (CategoryHierarchy self self level))
    (self.log)
    None)
  (defn _constructor3 [self rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface]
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
    (return (AbPath (+ (str (self.getRootFilePath)) (str (. (self.getProperties) (getPath (self.getHierarchy))))) (. (self.getProperties) (getFileName)))))
  (defn getWebAppPath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (setv categoryInterface (self.categoryHierarchyInterface.getRoot))
    (return (. (categoryInterface.getProperties) (getWebAppPath))))
  (defn getPath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return (self.categoryPropertiesInterface.getPath self.categoryHierarchyInterface)))
  (defn addChildProperty [self categoryPropertiesInterface]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_addChildProperty_unlocked") (__get__ self __class__)) categoryPropertiesInterface)))
    None)
  (defn _addChildProperty_unlocked [self categoryPropertiesInterface]
    (import org.allbinary.business.category.properties.CategoryPropertiesInterface [CategoryPropertiesInterface])
    (self.typeVector.add self.PROPERTIES)
    (return (self.childCategoryVector.add categoryPropertiesInterface)))
  (defn addChild [self categoryInterface]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_addChild_unlocked") (__get__ self __class__)) categoryInterface)))
    None)
  (defn _addChild_unlocked [self categoryInterface]
    (import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface [CategoryHierarchyInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (self.removeDuplicateChild categoryInterface)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
      (self.logUtil.putF "adding" self "addChild"))
    (setv childCategoryHierarchyInterface (categoryInterface.getHierarchy))
    (childCategoryHierarchyInterface.setParent self)
    (childCategoryHierarchyInterface.setRoot (. (self.getHierarchy) (getRoot)))
    (categoryInterface.setHierarchy childCategoryHierarchyInterface)
    (self.typeVector.add self.CATEGORY)
    (return (self.childCategoryVector.add categoryInterface)))
  (defn getChildNodes [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.childCategoryVector))
  (defn removeChild [self categoryInterface]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_removeChild_unlocked") (__get__ self __class__)) categoryInterface)))
    None)
  (defn _removeChild_unlocked [self categoryInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv removalVector (BasicArrayListD))
    (setv bool_return False)
    (setv size (self.childCategoryVector.size))
    (for [index (range 0 size)]
      (when (= self.CATEGORY (self.typeVector.get index))
        (setv anyType (self.childCategoryVector.get index))
        (setv currentCategoryInterface anyType)
        (when (= (. (currentCategoryInterface.getProperties) (getValue) (compareTo (. (categoryInterface.getProperties) (getValue)))) 0)
          (removalVector.add currentCategoryInterface)
          (setv bool_return True))))
    (self.removal removalVector)
    (return bool_return))
  (defn removal [self removalVector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv removalSize (removalVector.size))
    (for [index (range 0 removalSize)]
      (setv anyType (removalVector.get index))
      (setv objectIndex (self.childCategoryVector.indexOf anyType))
      (self.typeVector.remove objectIndex)
      (self.childCategoryVector.remove objectIndex))
    None)
  (defn removeDuplicateChild [self categoryInterface]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_removeDuplicateChild_unlocked") (__get__ self __class__)) categoryInterface)))
    None)
  (defn _removeDuplicateChild_unlocked [self categoryInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.business.category.properties.CategoryPropertiesInterface [CategoryPropertiesInterface])
    (setv removalVector (BasicArrayListD))
    (setv bool_return False)
    (setv size (self.childCategoryVector.size))
    (for [index (range 0 size)]
      (setv anyType (self.childCategoryVector.get index))
      (cond
        (= self.PROPERTIES (self.typeVector.get index))
          (do
            (setv categoryPropertiesInterface anyType)
            (when (= (. (categoryInterface.getProperties) (getValue) (compareTo (categoryPropertiesInterface.getValue))) 0)
              (removalVector.add categoryPropertiesInterface)
              (setv bool_return True)
              (break)))
        (= self.CATEGORY (self.typeVector.get index))
          (do
            (setv existingCategoryInterface anyType)
            (setv categoryPropertiesInterface (existingCategoryInterface.getProperties))
            (when (= (. (categoryInterface.getProperties) (getValue) (compareTo (categoryPropertiesInterface.getValue))) 0)
              (removalVector.add existingCategoryInterface)
              (setv bool_return True)
              (break)))))
    (self.removal removalVector)
    (return bool_return))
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
  (defn setProperties [self categoryPropertiesInterface]
    (import org.allbinary.business.category.properties.CategoryPropertiesInterface [CategoryPropertiesInterface])
    (setv self.categoryPropertiesInterface categoryPropertiesInterface)
    None)
  (defn getHierarchy [self]
    (import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface [CategoryHierarchyInterface])
    (return self.categoryHierarchyInterface))
  (defn setHierarchy [self categoryHierarchyInterface]
    (import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface [CategoryHierarchyInterface])
    (setv self.categoryHierarchyInterface categoryHierarchyInterface)
    None)
  (defn isValid [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_isValid_unlocked") (__get__ self __class__)))))
    None)
  (defn _isValid_unlocked [self]
    (import org.allbinary.business.category.properties.CategoryPropertiesInterface [CategoryPropertiesInterface])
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
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self document]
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

