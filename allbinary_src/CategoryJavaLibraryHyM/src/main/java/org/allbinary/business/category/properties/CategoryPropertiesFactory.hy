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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface [CategoryPropertiesFactoryInterface])
(defclass CategoryPropertiesFactory [CategoryPropertiesFactoryInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "categoryPropertiesInterface" (vars self))
      (setv self.categoryPropertiesInterface None))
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
    (import org.allbinary.business.category.properties.CategoryProperties [CategoryProperties])
    (__class__._init_fields self)
    (setv self.categoryPropertiesInterface (CategoryProperties name))
    None)
  (defn _constructor1_2 [self #^ Node node]
    (import org.allbinary.business.category.properties.CategoryProperties [CategoryProperties])
    (import org.w3c.dom.Node [Node])
    (__class__._init_fields self)
    (setv self.categoryPropertiesInterface (CategoryProperties node))
    None)
  (defn _constructor1_3 [self #^ HashMap categoryPropertiesHashMap]
    (import org.allbinary.business.category.properties.CategoryProperties [CategoryProperties])
    (import java.util.HashMap [HashMap])
    (__class__._init_fields self)
    (setv self.categoryPropertiesInterface (CategoryProperties categoryPropertiesHashMap))
    None)
  (defn getInstance [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (return self.categoryPropertiesInterface)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) ENTITYFACTORYERROR))
          (self.logUtil.put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e))
        (return None)))
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

