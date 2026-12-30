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
; package org.allbinary.logic.communication.smtp.configuration.user.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass UserEmailEventConfigurationView [DomNodeInterface]
  (defn _init_fields [self]
    (when (not-in "userEmailEventConfigurationInterface" (vars self))
      (setv self.userEmailEventConfigurationInterface None))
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
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationData [UserEmailEventConfigurationData])
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationData [UserEmailEventConfigurationData])
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationData [UserEmailEventConfigurationData])
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationData [UserEmailEventConfigurationData])
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfiguration [UserEmailEventConfiguration])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (__class__._init_fields self)
    (setv childNodeList (node.getChildNodes))
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (setv name (DomNodeHelper.getTextNodeValue UserEmailEventConfigurationData.NAME childNodeList))
    (hashMap.put UserEmailEventConfigurationData.NAME name)
    (setv eventListenerClassPath (DomNodeHelper.getTextNodeValue UserEmailEventConfigurationData.LISTENER_CLASSPATH childNodeList))
    (hashMap.put UserEmailEventConfigurationData.LISTENER_CLASSPATH eventListenerClassPath)
    (self.setUserEmailEventConfigurationInterface (UserEmailEventConfiguration hashMap))
    None)
  (defn _constructor1_2 [self #^ UserEmailEventConfigurationInterface userEmailEventConfigurationInterface]
    (__class__._init_fields self)
    (self.setUserEmailEventConfigurationInterface userEmailEventConfigurationInterface)
    None)
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationMapping [UserEmailEventConfigurationMapping])
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationData [UserEmailEventConfigurationData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv userEmailEventConfigurationMapping (UserEmailEventConfigurationMapping (self.getUserEmailEventConfigurationInterface)))
    (setv hashMap (userEmailEventConfigurationMapping.toHashMap))
    (setv node ((getattr ModDomHelper "createNameValueNodes_j3_2" ModDomHelper.createNameValueNodes) document UserEmailEventConfigurationData.NAME hashMap))
    (return node))
  (defn getUserEmailEventConfigurationInterface [self]
    (return self.userEmailEventConfigurationInterface))
  (defn setUserEmailEventConfigurationInterface [self #^ UserEmailEventConfigurationInterface userEmailEventConfigurationInterface]
    (setv self.userEmailEventConfigurationInterface userEmailEventConfigurationInterface)
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList

