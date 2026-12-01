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
; package org.allbinary.business.category.properties
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import org.allbinary.business.category.properties.CategoryPropertiesInterface [CategoryPropertiesInterface])
(defclass CategoryProperties [CategoryPropertiesInterface]
  (setv #^ int MAXDEPTH 100)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "category" (vars self))
      (setv self.category None))
    None)
  (defn __init__ [self #* args]
    (when (= (len args) 1)
      (__class__.__jconstructor1 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (cond
      (and True (or (is (get args 0) None) (isinstance (get args 0) str)))
        (__class__._constructor1_1 self #* args)
      (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Node")))))
        (__class__._constructor1_2 self #* args)
      True
        (__class__._constructor1_3 self #* args))
    None)
  (defn _constructor1_1 [self name]
    (__class__._init_fields self)
    (setv self.category name)
    None)
  (defn _constructor1_2 [self node]
    (import org.allbinary.business.category.CategoryUtil [CategoryUtil])
    (import org.w3c.dom.Node [Node])
    (__class__._init_fields self)
    (setv self.category (CategoryUtil.getNameFromNode node))
    None)
  (defn _constructor1_3 [self categoryPropertiesHashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (__class__._init_fields self)
    (setv self.category (str (categoryPropertiesHashMap.get (. (CategoryData.getInstance) NAME))))
    None)
  (defn isRealRoot [self]
    (return False))
  (defn isRoot [self]
    (return False))
  (defn getKey [self]
    (return (self.getValue)))
  (defn getValue [self]
    (return self.category))
  (defn getPath [self categoryHierarchyInterface]
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface [CategoryHierarchyInterface])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv abPathData (AbPathData.getInstance))
    (setv pathStringBuffer (StringMaker))
    (setv list_ (BasicArrayListD))
    (setv nextParentCategoryInterface (categoryHierarchyInterface.getParent))
    (when (is-not self (nextParentCategoryInterface.getProperties))
      (setv depthIndex 0)
      (while (is-not nextParentCategoryInterface None)
        (when (java_predicate (nextParentCategoryInterface.getProperties) "isRealRoot")
          (break))
        (if (java_predicate (nextParentCategoryInterface.getProperties) "isRoot")
          (list_.addAt 0 (str (nextParentCategoryInterface.getPath)))
          (do
            (pathStringBuffer.delete 0 (pathStringBuffer.length))
            (list_.addAt 0 (str (. (pathStringBuffer.append abPathData.SEPARATOR) (append (. (nextParentCategoryInterface.getProperties) (getValue))))))))
        (when (= nextParentCategoryInterface (. (nextParentCategoryInterface.getHierarchy) (getParent)))
          (break))
        (setv nextParentCategoryInterface (. (nextParentCategoryInterface.getHierarchy) (getParent)))
        (+= depthIndex 1)
        (when (> depthIndex CategoryProperties.MAXDEPTH)
          (raise (Exception "Probably Major Error")))))
    (pathStringBuffer.delete 0 (pathStringBuffer.length))
    (. (pathStringBuffer.append abPathData.SEPARATOR) (append (self.getValue)))
    (setv size (list_.size))
    (for [index (range 0 size)]
      (pathStringBuffer.append (list_.get index)))
    (pathStringBuffer.append abPathData.SEPARATOR)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
      (self.logUtil.putF (+ "path = " (str pathStringBuffer)) self "getPath"))
    (return (AbPath (str pathStringBuffer) (. (StringUtil.getInstance) EMPTY_STRING))))
  (defn getFileName [self]
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (return (+ (self.getValue) (. (AbPathData.getInstance) EXTENSION_SEP) (. (CategoryData.getInstance) UNCRYPTED_EXTENSION))))
  (defn getWebAppPath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (raise (Exception "Not Root")))
  (defn setValue [self value]
    (setv self.category value)
    None)
  (defn isValid [self]
    (import org.allbinary.logic.communication.sql.AbSqlData [AbSqlData])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv returnBoolean False)
    (when (. (StringValidationUtil.getInstance) (isValidRequired self.category 1 AbSqlData.MAXSTRING))
      (setv returnBoolean True))
    (return returnBoolean))
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv categoryHashMap (. (StdUtil.getInstance) (createHashMap)))
    (categoryHashMap.put (. (CategoryData.getInstance) NAME) self.category)
    (return categoryHashMap))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv categoryVector (BasicArrayListD))
    (categoryVector.add self.category)
    (return categoryVector))
  (defn toValidationInfoDoc [self]
    (import org.w3c.dom.Document [Document])
    (return None))
  (defn toValidationInfoNode [self document]
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn validationInfo [self]
    (return None)))

; from java.util.HashMap import HashMap
; from org.allbinary.business.category.CategoryData import CategoryData
; from org.allbinary.business.category.CategoryInterface import CategoryInterface
; from org.allbinary.business.category.CategoryUtil import CategoryUtil
; from org.allbinary.business.category.hierarchy.CategoryHierarchyInterface import CategoryHierarchyInterface
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.sql.AbSqlData import AbSqlData
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

