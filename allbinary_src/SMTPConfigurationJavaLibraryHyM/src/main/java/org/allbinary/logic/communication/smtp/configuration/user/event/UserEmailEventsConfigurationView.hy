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
(defclass UserEmailEventsConfigurationView [DomNodeInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "userEmailEventsConfigurationInterface" (vars self))
      (setv self.userEmailEventsConfigurationInterface None))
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
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfiguration [UserEmailEventsConfiguration])
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationData [UserEmailEventConfigurationData])
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationView [UserEmailEventConfigurationView])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (__class__._init_fields self)
    (setv self.userEmailEventsConfigurationInterface (UserEmailEventsConfiguration))
    (setv childNodeList (node.getChildNodes))
    (setv emailEventConfigurationNodeVector (DomSearchHelper.getAllNodesNoThrow UserEmailEventConfigurationData.NAME childNodeList))
    (setv size (emailEventConfigurationNodeVector.size))
    (for [index (range 0 size)]
      (setv userEmailConfigurationNode (emailEventConfigurationNodeVector.get index))
      (setv userEmailEventConfigurationView (UserEmailEventConfigurationView userEmailConfigurationNode))
      (self.userEmailEventsConfigurationInterface.addUserEmailEventConfiguration (userEmailEventConfigurationView.getUserEmailEventConfigurationInterface)))
    None)
  (defn _constructor1_2 [self #^ UserEmailEventsConfigurationInterface userEmailEventsConfigurationInterface]
    (__class__._init_fields self)
    (setv self.userEmailEventsConfigurationInterface userEmailEventsConfigurationInterface)
    None)
  (defn getUserEmailEventsConfigurationInterface [self]
    (return self.userEmailEventsConfigurationInterface))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationMapping [UserEmailEventsConfigurationMapping])
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationData [UserEmailEventsConfigurationData])
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventConfigurationView [UserEmailEventConfigurationView])
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv userEmailConfigurationMapping (UserEmailEventsConfigurationMapping self.userEmailEventsConfigurationInterface))
    (setv node (document.createElement UserEmailEventsConfigurationData.NAME))
    (setv emailEventHashMap (. (self.getUserEmailEventsConfigurationInterface) (getEventConfigurationHashMap)))
    (setv set (emailEventHashMap.keySet))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
      (self.logUtil.putF (+ "Number Of Email Events Specified in file: " (str (set.size))) self self.commonStrings.CONSTRUCTOR))
    (setv eventNameArray (set.toArray))
    (setv size (len eventNameArray))
    (for [index (range 0 size)]
      (setv eventName (get eventNameArray index))
      (setv userEmailEventsConfigurationInterface (emailEventHashMap.get eventName))
      (setv userEmailEventConfigurationView (UserEmailEventConfigurationView userEmailEventsConfigurationInterface))
      (node.appendChild (userEmailEventConfigurationView.toXmlNode document)))
    (return node)))

; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

