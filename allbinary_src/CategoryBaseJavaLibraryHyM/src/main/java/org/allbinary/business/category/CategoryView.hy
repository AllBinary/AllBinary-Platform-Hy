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
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass CategoryView [DomNodeInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "categoryInterface" (vars self))
      (setv self.categoryInterface None))
    None)
  (defn __init__ [self #^ CategoryInterface categoryInterface]
    (__class__._init_fields self)
    (setv self.categoryInterface categoryInterface)
    None)
  (defn getCategoryInterface [self]
    (return self.categoryInterface))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.business.category.CategoryData [CategoryData])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.category.properties.CategoryPropertiesInterface [CategoryPropertiesInterface])
    (import org.allbinary.business.category.properties.CategoryPropertiesView [CategoryPropertiesView])
    (import org.allbinary.logic.java.anyType.InterfaceUtil [InterfaceUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv node (document.createElement (. (CategoryData.getInstance) NAME)))
    (setv childCategoryVector (self.categoryInterface.getChildNodes))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
      (self.logUtil.putF (+ "Number Of Children: " (str (childCategoryVector.size))) self "toXmlNode"))
    (setv size (childCategoryVector.size))
    (for [i (range 0 size)]
      (setv anyType (childCategoryVector.get i))
      (setv categoryPropertiesInterface None)
      (cond
        (InterfaceUtil.isImplemented "CategoryPropertiesInterface" anyType)
          (setv categoryPropertiesInterface anyType)
        (InterfaceUtil.isImplemented "CategoryInterface" anyType)
          (do
            (setv categoryInterface anyType)
            (setv categoryPropertiesInterface (categoryInterface.getProperties)))
        True
          (do
            (setv isImpl (InterfaceUtil.viewAll (type anyType) (. (CommonSeps.getInstance) NEW_LINE)))
            (raise (Exception (+ "CategoryView found unknown object.\n" "Show Testing:" (if (is-not isImpl None) isImpl "null"))))))
      (setv childCategoryNode (. (CategoryPropertiesView categoryPropertiesInterface) (toXmlNode document)))
      (node.appendChild childCategoryNode))
    (return node)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.category.properties.CategoryPropertiesInterface import CategoryPropertiesInterface
; from org.allbinary.business.category.properties.CategoryPropertiesView import CategoryPropertiesView
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.java.anyType.InterfaceUtil import InterfaceUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

