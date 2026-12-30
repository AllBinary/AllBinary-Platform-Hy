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
; package org.allbinary.business.context.configuration
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass ContextConfigurationView [DomNodeInterface]
  (defn _init_fields [self]
    (when (not-in "contextConfigurationInterface" (vars self))
      (setv self.contextConfigurationInterface None))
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
    (import org.allbinary.business.context.configuration.ContextConfiguration [ContextConfiguration])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationData [EmailServerConfigurationData])
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface [EmailServerConfigurationInterface])
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationView [EmailServerConfigurationView])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (__class__._init_fields self)
    (setv childNodeList (node.getChildNodes))
    (setv self.contextConfigurationInterface (ContextConfiguration))
    (setv emailConfigurationNode (DomSearchHelper.getNode EmailServerConfigurationData.NAME childNodeList))
    (setv emailServerConfigurationView (EmailServerConfigurationView emailConfigurationNode))
    (self.contextConfigurationInterface.setEmailServerConfigurationInterface (emailServerConfigurationView.getEmailConfigurationInterface))
    None)
  (defn _constructor1_2 [self #^ ContextConfigurationInterface contextConfigurationInterface]
    (__class__._init_fields self)
    (setv self.contextConfigurationInterface contextConfigurationInterface)
    None)
  (defn getContextConfigurationInterface [self]
    (return self.contextConfigurationInterface))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.business.context.configuration.ContextConfigurationData [ContextConfigurationData])
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationView [EmailServerConfigurationView])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (document.createElement (. (ContextConfigurationData.getInstance) NAME)))
    (setv emailServerConfigurationView (EmailServerConfigurationView (. (self.getContextConfigurationInterface) (getEmailServerConfigurationInterface))))
    (node.appendChild (emailServerConfigurationView.toXmlNode document))
    (return node)))

; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationData import EmailServerConfigurationData
; from org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationInterface import EmailServerConfigurationInterface
; from org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationView import EmailServerConfigurationView
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList

