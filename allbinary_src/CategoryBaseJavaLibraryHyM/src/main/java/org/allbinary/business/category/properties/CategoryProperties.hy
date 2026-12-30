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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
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
  (defn _constructor1_1 [self #^ str name]
    (__class__._init_fields self)
    (setv self.category name)
    None)
  (defn _constructor1_2 [self #^ Node node]
    (import org.allbinary.business.category.CategoryUtil [CategoryUtil])
    (import org.w3c.dom.Node [Node])
    (__class__._init_fields self)
    (setv self.category (CategoryUtil.getNameFromNode node))
    None)
  (defn _constructor1_3 [self #^ HashMap categoryPropertiesHashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (__class__._init_fields self)
    (setv self.category (java_new_string (categoryPropertiesHashMap.get (. (CategoryData.getInstance) NAME))))
    None)
  (defn isRealRoot [self]
    (return False))
  (defn isRoot [self]
    (return False))
  (defn getKey [self]
    (return (self.getValue)))
  (defn getValue [self]
    (return self.category))
  (defn getPath [self #^ CategoryHierarchyInterface categoryHierarchyInterface]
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
        (when (is nextParentCategoryInterface (. (nextParentCategoryInterface.getHierarchy) (getParent)))
          (break))
        (setv nextParentCategoryInterface (. (nextParentCategoryInterface.getHierarchy) (getParent)))
        (setv depthIndex (if (!= depthIndex 2147483647) (+ depthIndex 1) (- 2147483648)))
        (when (> depthIndex CategoryProperties.MAXDEPTH)
          (raise (Exception "Probably Major Error")))))
    (pathStringBuffer.delete 0 (pathStringBuffer.length))
    (. (pathStringBuffer.append abPathData.SEPARATOR) (append (self.getValue)))
    (setv size (list_.size))
    (for [index (range 0 size)]
      (pathStringBuffer.append (list_.get index)))
    (pathStringBuffer.append abPathData.SEPARATOR)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
      (self.logUtil.putF (+ "path = " (if (is-not (setx _js (str pathStringBuffer)) None) _js "null")) self "getPath"))
    (return (AbPath (str pathStringBuffer) (. (StringUtil.getInstance) EMPTY_STRING))))
  (defn getFileName [self]
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (return (+ (if (is-not (setx _js (self.getValue)) None) _js "null") (if (is-not (setx _js (. (AbPathData.getInstance) EXTENSION_SEP)) None) _js "null") (if (is-not (setx _js (. (CategoryData.getInstance) UNCRYPTED_EXTENSION)) None) _js "null"))))
  (defn getWebAppPath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (raise (Exception "Not Root")))
  (defn setValue [self #^ str value]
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
  (defn toValidationInfoNode [self #^ Document document]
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

