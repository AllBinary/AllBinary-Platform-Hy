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
; package org.allbinary.logic.communication.smtp.configuration.user
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass UserEmailConfigurationView [DomNodeInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "userEmailConfigurationInterface" (vars self))
      (setv self.userEmailConfigurationInterface None))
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
    (import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfiguration [UserEmailConfiguration])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationData [UserEmailEventsConfigurationData])
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationView [UserEmailEventsConfigurationView])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
      (self.logUtil.putF self.commonStrings.CONSTRUCTOR self self.commonStrings.CONSTRUCTOR))
    (setv self.userEmailConfigurationInterface (UserEmailConfiguration))
    (setv childNodeList (node.getChildNodes))
    (setv userEmailEventsConfigurationNode (DomSearchHelper.getNodeNoThrow UserEmailEventsConfigurationData.NAME childNodeList))
    (setv userEmailEventsConfigurationView (UserEmailEventsConfigurationView userEmailEventsConfigurationNode))
    (self.userEmailConfigurationInterface.setUserEmailEventsConfigurationInterface (userEmailEventsConfigurationView.getUserEmailEventsConfigurationInterface))
    None)
  (defn _constructor1_2 [self #^ UserEmailConfigurationInterface userEmailConfigurationInterface]
    (__class__._init_fields self)
    (setv self.userEmailConfigurationInterface userEmailConfigurationInterface)
    None)
  (defn getEmailConfigurationInterface [self]
    (return self.userEmailConfigurationInterface))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationMapping [UserEmailConfigurationMapping])
    (import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationData [UserEmailConfigurationData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationInterface [UserEmailEventsConfigurationInterface])
    (import org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationView [UserEmailEventsConfigurationView])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv emailConfigurationMapping (UserEmailConfigurationMapping self.userEmailConfigurationInterface))
    (setv hashMap (emailConfigurationMapping.toHashMap))
    (setv node ((getattr ModDomHelper "createNameValueNodes_j3_2" ModDomHelper.createNameValueNodes) document UserEmailConfigurationData.NAME hashMap))
    (setv userEmailConfigurationInterface (self.getEmailConfigurationInterface))
    (setv userEmailEventsConfigurationInterface (userEmailConfigurationInterface.getUserEmailEventsConfigurationInterface))
    (setv userEmailEventsConfigurationView (UserEmailEventsConfigurationView userEmailEventsConfigurationInterface))
    (node.appendChild (userEmailEventsConfigurationView.toXmlNode document))
    (return node)))

; from java.util.HashMap import HashMap
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationData import UserEmailEventsConfigurationData
; from org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationInterface import UserEmailEventsConfigurationInterface
; from org.allbinary.logic.communication.smtp.configuration.user.event.UserEmailEventsConfigurationView import UserEmailEventsConfigurationView
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

