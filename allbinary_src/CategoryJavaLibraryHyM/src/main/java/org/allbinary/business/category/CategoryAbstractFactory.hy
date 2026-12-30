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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.business.category.CategoryFactoryInterface [CategoryFactoryInterface])
(defclass CategoryAbstractFactory [CategoryFactoryInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getRootInstance_j0 [self]
    (raise (RuntimeError)))
  (defn getRootInstance_j1 [self #^ AbPath categoryAbPath]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (raise (RuntimeError)))
  (defn getRootInstance [self #* args]
    (setv implementation (__class__.__dict__.get (+ "getRootInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getRootInstance #* args))))
  (defn getRootInstanceFromNode [self #^ Node node]
    (import org.w3c.dom.Node [Node])
    (raise (RuntimeError)))
  (defn getInstance_j1_1 [self #^ str categoryName]
    (import org.allbinary.business.category.Category [Category])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactory [CategoryPropertiesFactory])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
        (self.logUtil.putF self.commonStrings.START self "getInstance(String)"))
      (setv categoryPropertiesFactoryInterface (CategoryPropertiesFactory categoryName))
      (return (Category categoryPropertiesFactoryInterface))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) ENTITYFACTORYERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getInstance(String, int)" e))
        (return None)))
    None)
  (defn getInstance_j3_1 [self #^ CategoryInterface rootCategoryInterface #^ CategoryInterface parentCategoryInterface #^ str categoryName]
    (import org.allbinary.business.category.Category [Category])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactory [CategoryPropertiesFactory])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
        (self.logUtil.putF self.commonStrings.START self "getInstance(CategoryInterface, CategoryInterface, String)"))
      (setv categoryPropertiesFactoryInterface (CategoryPropertiesFactory categoryName))
      (return (Category rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) ENTITYFACTORYERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getInstance(CategoryInterface, CategoryInterface , String, int)" e))
        (return None)))
    None)
  (defn getInstance_j1_2 [self #^ Node node]
    (import org.allbinary.business.category.Category [Category])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactory [CategoryPropertiesFactory])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
        (self.logUtil.putF self.commonStrings.START self "getInstance(Node)"))
      (setv categoryPropertiesFactoryInterface (CategoryPropertiesFactory node))
      (return (Category categoryPropertiesFactoryInterface))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) ENTITYFACTORYERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getInstance(Node, int)" e))
        (return None)))
    None)
  (defn getInstance_j3_2 [self #^ CategoryInterface rootCategoryInterface #^ CategoryInterface parentCategoryInterface #^ Node node]
    (import org.allbinary.business.category.Category [Category])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactory [CategoryPropertiesFactory])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
        (self.logUtil.putF self.commonStrings.START self "getInstance(CategoryInterface, CategoryInterface, Node)"))
      (setv categoryPropertiesFactoryInterface (CategoryPropertiesFactory node))
      (return (Category rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) ENTITYFACTORYERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getInstance(CategoryInterface, CategoryInterface, Node, int)" e))
        (return None)))
    None)
  (defn getInstance_j3_3 [self #^ CategoryInterface rootCategoryInterface #^ CategoryInterface parentCategoryInterface #^ HashMap categoryPropertiesHashMap]
    (import org.allbinary.business.category.Category [Category])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactory [CategoryPropertiesFactory])
    (import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
        (self.logUtil.putF self.commonStrings.START self "getInstance(CategoryInterface, CategoryInterface, HashMap)"))
      (setv categoryPropertiesFactoryInterface (CategoryPropertiesFactory categoryPropertiesHashMap))
      (return (Category rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORYERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "getInstance(CategoryInterface, CategoryInterface, HashMap)" e))
        (return None)))
    None)
  (defn getInstance [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (isinstance (get args 0) str)))
      (return ((. (get __class__.__dict__ "getInstance_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "getInstance_j1_2") (__get__ self __class__)) #* args)))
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
; from org.allbinary.business.category.properties.CategoryPropertiesFactory import CategoryPropertiesFactory
; from org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface import CategoryPropertiesFactoryInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

