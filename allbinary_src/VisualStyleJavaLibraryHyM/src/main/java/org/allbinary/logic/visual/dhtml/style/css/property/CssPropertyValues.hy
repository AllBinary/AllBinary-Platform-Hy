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
; package org.allbinary.logic.visual.dhtml.style.css.property
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass CssPropertyValues [DomNodeInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "propertyValueVector" (vars self))
      (setv self.propertyValueVector None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor0 [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
    (setv self.propertyValueVector (BasicArrayListD))
    None)
  (defn _constructor1 [self #^ Node node]
    (import org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValueData [CssPropertyValueData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.data.tree.dom.DomData [DomData])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (setv indexPropertyValueHashMap (. (StdUtil.getInstance) (createHashMap)))
    (setv self.propertyValueVector (BasicArrayListD))
    (setv cssPropertyNodeVector (DomSearchHelper.getAllNodes (. (CssPropertyValueData.getInstance) NAME) (node.getChildNodes)))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) STYLE))
      (self.logUtil.putF (+ "Number Of Properties: " (str (cssPropertyNodeVector.size))) self "CssProperties()"))
    (setv size (cssPropertyNodeVector.size))
    (for [index (range 0 size)]
      (setv cssPropertyValueNode (cssPropertyNodeVector.get index))
      (setv valueNode (DomSearchHelper.getNode DomData.VALUE (cssPropertyValueNode.getChildNodes)))
      (setv propertyValue (DomNodeHelper.getTextNodeValue valueNode))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) STYLE))
        (self.logUtil.putF (+ "Property Value: " (if (is-not propertyValue None) propertyValue "null")) self "CssProperties()"))
      (setv indexNode (DomSearchHelper.getNode DomData.INDEX (cssPropertyValueNode.getChildNodes)))
      (setv indexValue (DomNodeHelper.getTextNodeValue indexNode))
      (indexPropertyValueHashMap.put indexValue propertyValue))
    (setv size2 (. (indexPropertyValueHashMap.keySet) (size)))
    (for [index (range 0 size2)]
      (setv indexInt (int index))
      (setv propertyValue (indexPropertyValueHashMap.get (str indexInt)))
      (self.propertyValueVector.add propertyValue))
    None)
  (defn toHashMap [self]
    (import org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValueData [CssPropertyValueData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv commonSeps (CommonSeps.getInstance))
    (setv cssPropertyValueData (CssPropertyValueData.getInstance))
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (setv stringBuffer (StringMaker))
    (setv size (self.propertyValueVector.size))
    (setv index 0)
    (while (< index size)
      (setv value (self.propertyValueVector.get index))
      (stringBuffer.delete 0 (stringBuffer.length))
      (stringBuffer.append cssPropertyValueData.NAME)
      (stringBuffer.append commonSeps.BRACKET_OPEN)
      (stringBuffer.appendint index)
      (stringBuffer.append commonSeps.BRACKET_CLOSE)
      (hashMap.put (str stringBuffer) value)
      (setv index (if (!= index 2147483647) (+ index 1) (- 2147483648)))
      (+= index 1))
    (return hashMap))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyData [CssPropertyData])
    (import org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValueData [CssPropertyValueData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (setv hashMap (self.toHashMap))
      (self.logUtil.putF (+ "CssPropertyValues HashMap: " (if (is-not (setx _js (str hashMap)) None) _js "null")) self "toXmlNode()"))
    (return ((getattr ModDomHelper "createNameValueIndexNodes_j4_2" ModDomHelper.createNameValueIndexNodes) document (. (CssPropertyData.getInstance) VALUES) (. (CssPropertyValueData.getInstance) NAME) self.propertyValueVector))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.data.tree.dom.DomData import DomData
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

