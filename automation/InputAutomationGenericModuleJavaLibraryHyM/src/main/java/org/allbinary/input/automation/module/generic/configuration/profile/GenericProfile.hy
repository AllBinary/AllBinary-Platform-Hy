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
; package org.allbinary.input.automation.module.generic.configuration.profile
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass GenericProfile []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "vector" (vars self))
      (setv self.vector None))
    (when (not-in "genericProfileActions" (vars self))
      (setv self.genericProfileActions None))
    None)
  (defn __init__ [self #* args]
    (when (= (len args) 1)
      (__class__.__jconstructor1 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Node")))))
      (__class__._constructor1_1 self #* args)
      (__class__._constructor1_2 self #* args))
    None)
  (defn _constructor1_1 [self #^ Node node]
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerData [GenericProfileDataWorkerData])
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType [GenericProfileDataWorkerType])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (__class__._init_fields self)
    (self.setName (DomNodeHelper.getTextNodeValue node))
    (setv self.vector (BasicArrayListD))
    (setv nodeList (node.getChildNodes))
    (self.logUtil.putF (+ "Name: " (if (is-not (setx _js (self.getName)) None) _js "null") " Child Nodes: " (java_str (nodeList.getLength))) self "Contructor")
    (setv index 0)
    (while (< index (nodeList.getLength))
      (setv profileNode (nodeList.item index))
      (when (= (java_compare_to (profileNode.getNodeName) GenericProfileDataWorkerData.NAME) 0)
        (setv genericProfileDataWorkerType (GenericProfileDataWorkerType.getInstance profileNode))
        (self.logUtil.putF (+ "Adding GenericProfileDataWorkerType: " (if (is-not (setx _js (str genericProfileDataWorkerType)) None) _js "null")) self "Contructor")
        (self.vector.add genericProfileDataWorkerType))
      (+= index 1))
    None)
  (defn _constructor1_2 [self #^ str name]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
    (self.setName name)
    (setv self.vector (BasicArrayListD))
    None)
  (defn getGenericProfileDataWorkerTypeVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.vector))
  (defn add [self #^ GenericProfileDataWorkerType genericProfileDataWorkerType]
    (when (not (self.vector.contains genericProfileDataWorkerType))
      (self.vector.add genericProfileDataWorkerType))
    None)
  (defn remove [self #^ GenericProfileDataWorkerType genericProfileDataWorkerType]
    (self.vector.remove genericProfileDataWorkerType)
    None)
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileData [GenericProfileData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (ModDomHelper.createTextNode document GenericProfileData.NAME self.name))
    (setv size (self.vector.size))
    (for [index (range 0 size)]
      (setv genericProfileDataWorkerType (self.vector.get index))
      (node.appendChild (genericProfileDataWorkerType.toXmlNode document)))
    (return node))
  (defn getName [self]
    (return self.name))
  (defn setName [self #^ str name]
    (setv self.name name)
    None)
  (defn getGenericProfileActions [self]
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions [GenericProfileActions])
    (return self.genericProfileActions))
  (defn setGenericProfileActions [self #^ GenericProfileActions genericProfileActions]
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions [GenericProfileActions])
    (setv self.genericProfileActions genericProfileActions)
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions import GenericProfileActions
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList

