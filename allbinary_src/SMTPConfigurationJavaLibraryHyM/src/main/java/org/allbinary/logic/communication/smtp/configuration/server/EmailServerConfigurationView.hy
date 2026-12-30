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
; package org.allbinary.logic.communication.smtp.configuration.server
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass EmailServerConfigurationView [DomNodeInterface]
  (defn _init_fields [self]
    (when (not-in "emailServerConfigurationInterface" (vars self))
      (setv self.emailServerConfigurationInterface None))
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
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationData [EmailServerConfigurationData])
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationData [EmailServerConfigurationData])
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationData [EmailServerConfigurationData])
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfiguration [EmailServerConfiguration])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (__class__._init_fields self)
    (setv childNodeList (node.getChildNodes))
    (setv server (DomNodeHelper.getTextNodeValue EmailServerConfigurationData.SERVER childNodeList))
    (setv accountName (DomNodeHelper.getTextNodeValue EmailServerConfigurationData.ACCOUNT childNodeList))
    (setv password (DomNodeHelper.getTextNodeValue EmailServerConfigurationData.PASSWORD childNodeList))
    (setv self.emailServerConfigurationInterface (EmailServerConfiguration accountName password server))
    None)
  (defn _constructor1_2 [self #^ EmailServerConfigurationInterface emailServerConfigurationInterface]
    (__class__._init_fields self)
    (setv self.emailServerConfigurationInterface emailServerConfigurationInterface)
    None)
  (defn getEmailConfigurationInterface [self]
    (return self.emailServerConfigurationInterface))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationMapping [EmailServerConfigurationMapping])
    (import org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationData [EmailServerConfigurationData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv emailConfigurationMapping (EmailServerConfigurationMapping self.emailServerConfigurationInterface))
    (setv hashMap (emailConfigurationMapping.toHashMap))
    (setv node ((getattr ModDomHelper "createNodeWithValueNodes_j3_1" ModDomHelper.createNodeWithValueNodes) document EmailServerConfigurationData.NAME hashMap))
    (return node)))

; from java.util.HashMap import HashMap
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList

