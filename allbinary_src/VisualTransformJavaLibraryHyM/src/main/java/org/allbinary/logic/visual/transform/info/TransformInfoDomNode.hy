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
; package org.allbinary.logic.visual.transform.info
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass TransformInfoDomNode []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "transformInfoInterface" (vars self))
      (setv self.transformInfoInterface None))
    (when (not-in "mappedName" (vars self))
      (setv self.mappedName None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__.__jconstructor1 self #* args)
      (= (len args) 2)
        (__class__.__jconstructor2 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Node")))))
      (__class__._constructor1_1 self #* args)
      (__class__._constructor1_2 self #* args))
    None)
  (defn __jconstructor2 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "TransformInfoInterface")))) (or (is (get args 1) None) (isinstance (get args 1) str)))
      (__class__._constructor2_1 self #* args)
      (__class__._constructor2_2 self #* args))
    None)
  (defn _constructor1_1 [self #^ Node node]
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (import org.allbinary.logic.visual.transform.info.TransformInfo [TransformInfo])
    (import org.allbinary.logic.visual.transform.info.TransformInfo [TransformInfo])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.w3c.dom.Attr [Attr])
    (import org.w3c.dom.NamedNodeMap [NamedNodeMap])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Constructing TransformInfo From TransformInfoDomNode: " (if (is-not (setx _js (node.getNodeName)) None) _js "null")) self "TransformInfoDomNode(Node node)"))
    (setv transformInfoData (TransformInfoData.getInstance))
    (setv attributes (node.getAttributes))
    (setv attrNode (attributes.getNamedItem transformInfoData.NAME))
    (setv name (attrNode.getValue))
    (setv nodeList (node.getChildNodes))
    (if (> (nodeList.getLength) 1)
      (do
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Constructing Complete TransformInfo Node For: ")
          (stringBuffer.append name)
          (stringBuffer.append " with ")
          (stringBuffer.appendint (int (nodeList.getLength)))
          (stringBuffer.append " children")
          (self.logUtil.putF (str stringBuffer) self "TransformInfoObjectConfigComponent(Node node)"))
        (setv objectFileNameNode (DomSearchHelper.getNode transformInfoData.OBJECTFILENAME nodeList))
        (setv objectFileName (DomNodeHelper.getTextNodeValue objectFileNameNode))
        (setv objectConfigFileNameNode (DomSearchHelper.getNode transformInfoData.OBJECTCONFIGFILENAME nodeList))
        (setv objectConfigFileName (DomNodeHelper.getTextNodeValue objectConfigFileNameNode))
        (setv templateFileNameNode (DomSearchHelper.getNode transformInfoData.TEMPLATEFILENAME nodeList))
        (setv templateFileName (DomNodeHelper.getTextNodeValue templateFileNameNode))
        (setv dataFileNameNode (DomSearchHelper.getNode transformInfoData.DATAFILENAME nodeList))
        (setv dataFileName (DomNodeHelper.getTextNodeValue dataFileNameNode))
        (setv self.transformInfoInterface (TransformInfo name objectFileName objectConfigFileName templateFileName dataFileName)))
      (do
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Constructing Partial TransformInfo Node For: ")
          (stringBuffer.append name)
          (stringBuffer.append " with ")
          (stringBuffer.appendint (int (nodeList.getLength)))
          (stringBuffer.append " children")
          (self.logUtil.putF (str stringBuffer) self "TransformInfoObjectConfigComponent(Node node)"))
        (setv self.transformInfoInterface (TransformInfo name))))
    (setv templateAttrNode (attributes.getNamedItem transformInfoData.MAPPED))
    (if (is-not templateAttrNode None)
      (setv self.mappedName (templateAttrNode.getValue))
      (setv self.mappedName (. (self.getTransformInfoInterface) (getName))))
    None)
  (defn _constructor1_2 [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._init_fields self)
    (setv self.transformInfoInterface transformInfoInterface)
    (setv self.mappedName (transformInfoInterface.getName))
    None)
  (defn _constructor2_1 [self #^ TransformInfoInterface transformInfoInterface #^ str mappedName]
    (__class__._init_fields self)
    (setv self.transformInfoInterface transformInfoInterface)
    (setv self.mappedName mappedName)
    None)
  (defn _constructor2_2 [self #^ str name #^ str mappedName]
    (import org.allbinary.logic.visual.transform.info.TransformInfo [TransformInfo])
    (__class__._init_fields self)
    (setv self.transformInfoInterface (TransformInfo name))
    (setv self.mappedName mappedName)
    None)
  (defn getTransformInfoInterface [self]
    (return self.transformInfoInterface))
  (defn getMappedName [self]
    (return self.mappedName))
  (defn getReplaceKey [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "<transform:component name=\"")
    (stringBuffer.append "body")
    (stringBuffer.append "\"/>")
    (setv key (str stringBuffer))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Component Key: " (if (is-not key None) key "null")) self "getReplaceKey()"))
    (return key)))

; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.w3c.dom.Attr import Attr
; from org.w3c.dom.NamedNodeMap import NamedNodeMap
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

