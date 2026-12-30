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
; package org.allbinary.business.user.modules.configuration
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass UserConfigurationView [DomNodeInterface]
  (defn _init_fields [self]
    (when (not-in "userConfigurationInterface" (vars self))
      (setv self.userConfigurationInterface None))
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
    (import org.allbinary.business.user.modules.configuration.UserConfiguration [UserConfiguration])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.time.created.TimeCreatedView [TimeCreatedView])
    (import org.allbinary.business.time.modified.TimeLastModifiedView [TimeLastModifiedView])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationData [UserEmailConfigurationData])
    (import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface [UserEmailConfigurationInterface])
    (import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationView [UserEmailConfigurationView])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (__class__._init_fields self)
    (setv self.userConfigurationInterface (UserConfiguration))
    (setv childNodeList (node.getChildNodes))
    (setv emailConfigurationNode (DomSearchHelper.getNode UserEmailConfigurationData.NAME childNodeList))
    (setv userEmailConfigurationView (UserEmailConfigurationView emailConfigurationNode))
    (setv userEmailConfigurationInterface (userEmailConfigurationView.getEmailConfigurationInterface))
    (self.userConfigurationInterface.setUserEmailConfigurationInterface userEmailConfigurationInterface)
    (setv timeCreatedNode (DomSearchHelper.getNode (. (EntryData.getInstance) TIMECREATED) childNodeList))
    (setv timeCreatedView (TimeCreatedView timeCreatedNode))
    (self.userConfigurationInterface.setTimeCreated (timeCreatedView.getTimeCreated))
    (setv timeLastModifiedNode (DomSearchHelper.getNode (. (EntryData.getInstance) LASTMODIFIED) childNodeList))
    (setv timeLastModifiedView (TimeLastModifiedView timeLastModifiedNode))
    (self.userConfigurationInterface.setTimeLastModified (timeLastModifiedView.getTimeLastModified))
    None)
  (defn _constructor1_2 [self #^ UserConfigurationInterface userConfigurationInterface]
    (__class__._init_fields self)
    (setv self.userConfigurationInterface userConfigurationInterface)
    None)
  (defn getUserConfigurationInterface [self]
    (return self.userConfigurationInterface))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.business.user.modules.configuration.UserConfigurationData [UserConfigurationData])
    (import org.allbinary.business.time.created.TimeCreatedView [TimeCreatedView])
    (import org.allbinary.business.time.modified.TimeLastModifiedView [TimeLastModifiedView])
    (import org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationView [UserEmailConfigurationView])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (document.createElement UserConfigurationData.NAME))
    (setv userEmailConfigurationView (UserEmailConfigurationView (self.userConfigurationInterface.getUserEmailConfigurationInterface)))
    (node.appendChild (userEmailConfigurationView.toXmlNode document))
    (setv timeCreatedView (TimeCreatedView (self.userConfigurationInterface.getTimeCreated)))
    (node.appendChild (timeCreatedView.toXmlNode document))
    (setv timeLastModifiedView (TimeLastModifiedView (self.userConfigurationInterface.getTimeLastModified)))
    (node.appendChild (timeLastModifiedView.toXmlNode document))
    (return node)))

; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.time.created.TimeCreatedView import TimeCreatedView
; from org.allbinary.business.time.modified.TimeLastModifiedView import TimeLastModifiedView
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationData import UserEmailConfigurationData
; from org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationInterface import UserEmailConfigurationInterface
; from org.allbinary.logic.communication.smtp.configuration.user.UserEmailConfigurationView import UserEmailConfigurationView
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList

