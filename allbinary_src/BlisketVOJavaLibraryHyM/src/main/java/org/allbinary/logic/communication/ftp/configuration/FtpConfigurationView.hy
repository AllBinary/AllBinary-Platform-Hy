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
; package org.allbinary.logic.communication.ftp.configuration
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass FtpConfigurationView [DomNodeInterface]
  (defn _init_fields [self]
    (when (not-in "ftpConfigurationInterface" (vars self))
      (setv self.ftpConfigurationInterface None))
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
    (import org.allbinary.logic.communication.ftp.configuration.FtpConfiguration [FtpConfiguration])
    (import org.allbinary.logic.communication.ftp.configuration.FtpConfigurationData [FtpConfigurationData])
    (import org.allbinary.logic.communication.ftp.configuration.FtpConfigurationData [FtpConfigurationData])
    (import org.allbinary.logic.communication.ftp.configuration.FtpConfigurationData [FtpConfigurationData])
    (import org.allbinary.logic.communication.ftp.configuration.FtpConfigurationData [FtpConfigurationData])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (__class__._init_fields self)
    (self.setFtpConfigurationInterface (FtpConfiguration))
    (setv chileNodeList (node.getChildNodes))
    (setv server (DomNodeHelper.getTextNodeValue FtpConfigurationData.SERVER chileNodeList))
    (. (self.getFtpConfigurationInterface) (setServer server))
    (setv userName (DomNodeHelper.getTextNodeValue FtpConfigurationData.USERNAME chileNodeList))
    (. (self.getFtpConfigurationInterface) (setUserName userName))
    (setv password (DomNodeHelper.getTextNodeValue FtpConfigurationData.PASSWORD chileNodeList))
    (. (self.getFtpConfigurationInterface) (setPassword password))
    (setv path (DomNodeHelper.getTextNodeValue FtpConfigurationData.PATH chileNodeList))
    (. (self.getFtpConfigurationInterface) (setPath path))
    None)
  (defn _constructor1_2 [self #^ FtpConfigurationInterface ftpConfigurationInterface]
    (__class__._init_fields self)
    (self.setFtpConfigurationInterface ftpConfigurationInterface)
    None)
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.logic.communication.ftp.configuration.FtpConfigurationMapping [FtpConfigurationMapping])
    (import org.allbinary.logic.communication.ftp.configuration.FtpConfigurationData [FtpConfigurationData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv ftpConfigurationMapping (FtpConfigurationMapping (self.getFtpConfigurationInterface)))
    (setv hashMap (ftpConfigurationMapping.toHashMap))
    (setv node ((getattr ModDomHelper "createNameValueNodes_j3_2" ModDomHelper.createNameValueNodes) document FtpConfigurationData.NAME hashMap))
    (return node))
  (defn getFtpConfigurationInterface [self]
    (return self.ftpConfigurationInterface))
  (defn setFtpConfigurationInterface [self #^ FtpConfigurationInterface ftpConfigurationInterface]
    (setv self.ftpConfigurationInterface ftpConfigurationInterface)
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList

