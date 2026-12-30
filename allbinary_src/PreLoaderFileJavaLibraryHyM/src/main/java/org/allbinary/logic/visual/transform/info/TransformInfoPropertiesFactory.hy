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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TransformInfoPropertiesFactory []
  (setv #^ TransformInfoPropertiesFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance_j0 []
    (return TransformInfoPropertiesFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance_j1 [self #^ Node node]
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (import org.allbinary.logic.visual.transform.info.TransformInfoProperties [TransformInfoProperties])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.w3c.dom.Attr [Attr])
    (import org.w3c.dom.NamedNodeMap [NamedNodeMap])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv transformInfoChildNodeList (node.getChildNodes))
    (setv transformInfoData (TransformInfoData.getInstance))
    (setv attributes (node.getAttributes))
    (setv attrNode (attributes.getNamedItem transformInfoData.NAME))
    (setv name (attrNode.getValue))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ (if (is-not (setx _js (. (CommonLabels.getInstance) NEXT)) None) _js "null") " View Name: " (if (is-not name None) name "null")) self "toTransformInfoPropertiesHashMap()"))
    (setv labelNode (DomSearchHelper.getNodeNoThrow transformInfoData.LABEL transformInfoChildNodeList))
    (setv label (DomNodeHelper.getTextNodesValue labelNode))
    (when (is label None)
      (setv label name))
    (setv descriptionNode (DomSearchHelper.getNode transformInfoData.DESCRIPTION transformInfoChildNodeList))
    (setv description (DomNodeHelper.getTextNodesValue descriptionNode))
    (setv objectFileNode (DomSearchHelper.getNode transformInfoData.OBJECTFILENAME transformInfoChildNodeList))
    (setv objectFileName (DomNodeHelper.getTextNodeValue objectFileNode))
    (setv objectConfigFileNode (DomSearchHelper.getNode transformInfoData.OBJECTCONFIGFILENAME transformInfoChildNodeList))
    (setv objectConfigFileName (DomNodeHelper.getTextNodeValue objectConfigFileNode))
    (setv templateFileNode (DomSearchHelper.getNode transformInfoData.TEMPLATEFILENAME transformInfoChildNodeList))
    (setv templateFileName (DomNodeHelper.getTextNodeValue templateFileNode))
    (setv transformInfoProperties (TransformInfoProperties name label description objectFileName objectConfigFileName templateFileName))
    (return transformInfoProperties))
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.w3c.dom.Attr import Attr
; from org.w3c.dom.NamedNodeMap import NamedNodeMap
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _TransformInfoPropertiesFactory_instance []
  (return (TransformInfoPropertiesFactory)))

(lazy_static TransformInfoPropertiesFactory "instance" _TransformInfoPropertiesFactory_instance)

