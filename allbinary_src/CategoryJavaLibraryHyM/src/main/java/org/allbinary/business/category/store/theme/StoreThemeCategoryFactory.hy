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
; package org.allbinary.business.category.store.theme
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.business.category.CategoryFactoryInterface [CategoryFactoryInterface])
(defclass StoreThemeCategoryFactory [CategoryFactoryInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "transformInfoInterface" (vars self))
      (setv self.transformInfoInterface None))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
      (self.logUtil.putF self.commonStrings.START self "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)"))
    (setv self.transformInfoInterface transformInfoInterface)
    None)
  (defn getRootInstance_j0 [self]
    (import org.allbinary.business.category.store.theme.StoreThemeCategory [StoreThemeCategory])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryPropertiesFactory [RootStoreThemeCategoryPropertiesFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv categoryPropertiesFactoryInterface (RootStoreThemeCategoryPropertiesFactory self.transformInfoInterface))
      (return (StoreThemeCategory self.transformInfoInterface categoryPropertiesFactoryInterface 0))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) ENTITYFACTORYERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getRootInstance()" e))
        (return None)))
    None)
  (defn getRootInstance_j1 [self #^ AbPath categoryAbPath]
    (import org.allbinary.business.category.store.theme.StoreThemeCategory [StoreThemeCategory])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.business.category.CategoryUtil [CategoryUtil])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryPropertiesFactory [RootStoreThemeCategoryPropertiesFactory])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv level (CategoryUtil.getPathLevel categoryAbPath))
      (setv categoryPropertiesFactoryInterface (RootStoreThemeCategoryPropertiesFactory self.transformInfoInterface categoryAbPath))
      (return (StoreThemeCategory self.transformInfoInterface categoryPropertiesFactoryInterface level))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) ENTITYFACTORYERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getRootInstance(String)" e))
        (return None)))
    None)
  (defn getRootInstance [self #* args]
    (setv implementation (__class__.__dict__.get (+ "getRootInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getRootInstance #* args))))
  (defn getRootInstanceFromNode [self #^ Node node]
    (import org.allbinary.business.category.store.theme.StoreThemeCategory [StoreThemeCategory])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.business.category.CategoryUtil [CategoryUtil])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryPropertiesFactory [RootStoreThemeCategoryPropertiesFactory])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv categoryPropertiesFactoryInterface (RootStoreThemeCategoryPropertiesFactory self.transformInfoInterface node))
      (setv categoryPath (AbPath (CategoryUtil.getNameFromNode node) (. (StringUtil.getInstance) EMPTY_STRING)))
      (setv level (CategoryUtil.getPathLevel categoryPath))
      (return (StoreThemeCategory self.transformInfoInterface node categoryPropertiesFactoryInterface level))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) ENTITYFACTORYERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getRootInstance(node)" e))
        (return None)))
    None)
  (defn getInstance_j2_1 [self #^ str categoryPath #^ int level]
    (import org.allbinary.business.category.store.theme.StoreThemeCategory [StoreThemeCategory])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactory [CategoryPropertiesFactory])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv categoryPropertiesFactoryInterface (CategoryPropertiesFactory categoryPath))
      (return (StoreThemeCategory self.transformInfoInterface categoryPropertiesFactoryInterface level))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) ENTITYFACTORYERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getInstance(String, int)" e))
        (return None)))
    None)
  (defn getInstance_j3_1 [self #^ CategoryInterface rootCategoryInterface #^ CategoryInterface parentCategoryInterface #^ str categoryPath]
    (import org.allbinary.business.category.store.theme.StoreThemeCategory [StoreThemeCategory])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactory [CategoryPropertiesFactory])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv categoryPropertiesFactoryInterface (CategoryPropertiesFactory categoryPath))
      (return (StoreThemeCategory self.transformInfoInterface rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) ENTITYFACTORYERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getInstance(CategoryInterface, CategoryInterface , String, int)" e))
        (return None)))
    None)
  (defn getInstance_j2_2 [self #^ Node node #^ int level]
    (import org.allbinary.business.category.store.theme.StoreThemeCategory [StoreThemeCategory])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactory [CategoryPropertiesFactory])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv categoryPropertiesFactoryInterface (CategoryPropertiesFactory node))
      (return (StoreThemeCategory self.transformInfoInterface categoryPropertiesFactoryInterface level))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) ENTITYFACTORYERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getInstance(Node, int)" e))
        (return None)))
    None)
  (defn getInstance_j3_2 [self #^ CategoryInterface rootCategoryInterface #^ CategoryInterface parentCategoryInterface #^ Node node]
    (import org.allbinary.business.category.store.theme.StoreThemeCategory [StoreThemeCategory])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactory [CategoryPropertiesFactory])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv categoryPropertiesFactoryInterface (CategoryPropertiesFactory node))
      (return (StoreThemeCategory self.transformInfoInterface rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) ENTITYFACTORYERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getInstance(CategoryInterface, CategoryInterface, Node, int)" e))
        (return None)))
    None)
  (defn getInstance_j2_3 [self #^ HashMap categoryPropertiesHashMap #^ int level]
    (import org.allbinary.business.category.store.theme.StoreThemeCategory [StoreThemeCategory])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactory [CategoryPropertiesFactory])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv categoryPropertiesFactoryInterface (CategoryPropertiesFactory categoryPropertiesHashMap))
      (return (StoreThemeCategory self.transformInfoInterface categoryPropertiesFactoryInterface level))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) ENTITYFACTORYERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getInstance(HashMap)" e))
        (return None)))
    None)
  (defn getInstance_j3_3 [self #^ CategoryInterface rootCategoryInterface #^ CategoryInterface parentCategoryInterface #^ HashMap categoryPropertiesHashMap]
    (import org.allbinary.business.category.store.theme.StoreThemeCategory [StoreThemeCategory])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.category.CategoryInterface [CategoryInterface])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactory [CategoryPropertiesFactory])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv categoryPropertiesFactoryInterface (CategoryPropertiesFactory categoryPropertiesHashMap))
      (return (StoreThemeCategory self.transformInfoInterface rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) ENTITYFACTORYERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getInstance(CategoryInterface, CategoryInterface, HashMap)" e))
        (return None)))
    None)
  (defn getInstance [self #* args]
    (when (and (= (len args) 2) True (or (is (get args 0) None) (isinstance (get args 0) str)) (isinstance (get args 1) int) (not (isinstance (get args 1) bool)))
      (return ((. (get __class__.__dict__ "getInstance_j2_1") (__get__ self __class__)) #* args)))
    (when (and (= (len args) 2) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Node")))) (isinstance (get args 1) int) (not (isinstance (get args 1) bool)))
      (return ((. (get __class__.__dict__ "getInstance_j2_2") (__get__ self __class__)) #* args)))
    (when (= (len args) 2)
      (return ((. (get __class__.__dict__ "getInstance_j2_3") (__get__ self __class__)) #* args)))
    (when (and (= (len args) 3) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "CategoryInterface")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "CategoryInterface")))) (or (is (get args 2) None) (isinstance (get args 2) str)))
      (return ((. (get __class__.__dict__ "getInstance_j3_1") (__get__ self __class__)) #* args)))
    (when (and (= (len args) 3) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "CategoryInterface")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "CategoryInterface")))) (or (is (get args 2) None) (any (gfor base (. (type (get args 2)) __mro__) (= base.__name__ "Node")))))
      (return ((. (get __class__.__dict__ "getInstance_j3_2") (__get__ self __class__)) #* args)))
    (when (= (len args) 3)
      (return ((. (get __class__.__dict__ "getInstance_j3_3") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from java.util.HashMap import HashMap
; from org.allbinary.business.category.CategoryInterface import CategoryInterface
; from org.allbinary.business.category.CategoryUtil import CategoryUtil
; from org.allbinary.business.category.properties.CategoryPropertiesFactory import CategoryPropertiesFactory
; from org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface import CategoryPropertiesFactoryInterface
; from org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryPropertiesFactory import RootStoreThemeCategoryPropertiesFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

