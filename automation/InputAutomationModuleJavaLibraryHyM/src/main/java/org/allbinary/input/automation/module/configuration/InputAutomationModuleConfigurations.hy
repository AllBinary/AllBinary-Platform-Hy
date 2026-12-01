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
; package org.allbinary.input.automation.module.configuration
(import __future__ [annotations])
(defclass InputAutomationModuleConfigurations []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "hashMap" (vars self))
      (setv self.hashMap None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 2)
        (__class__.__jconstructor2 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 0)
        (__class__._constructor0 self #* args))
    None)
  (defn __jconstructor2 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbeClientInformationInterface")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "File")))))
      (__class__._constructor2_1 self #* args)
      (__class__._constructor2_2 self #* args))
    None)
  (defn _constructor2_1 [self abeClientInformation file]
    (import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration [InputAutomationModuleConfiguration])
    (import java.io.File [File])
    (import java.io.FileInputStream [FileInputStream])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.input.automation.module.InputAutomationModuleData [InputAutomationModuleData])
    (import org.allbinary.input.automation.module.NewInputAutomationModulesData [NewInputAutomationModulesData])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (__class__._init_fields self)
    (self.setHashMap (HashMap))
    (setv bytes (* [0] 100000))
    (setv idFile (FileInputStream file))
    (setv length (idFile.read bytes))
    (setv data (. (bytes bytes) (decode)))
    (setv endIndex (data.rfind ">"))
    (setv document (DomDocumentHelper.create (cut data 0 (+ endIndex 1) None)))
    (setv nodeList (document.getElementsByTagName NewInputAutomationModulesData.NAME))
    (when (> (nodeList.getLength) 0)
      (setv nameNodeList (document.getElementsByTagName InputAutomationModuleData.NAME))
      (self.logUtil.putF (+ "Number Of Module(s) Specified: " (str (nameNodeList.getLength))) self "Contructor")
      (for [index (range 0 (nameNodeList.getLength))]
        (setv node (nameNodeList.item index))
        (self.add (InputAutomationModuleConfiguration abeClientInformation node))))
    None)
  (defn _constructor2_2 [self abeClientInformation document]
    (import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration [InputAutomationModuleConfiguration])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.input.automation.module.InputAutomationModuleData [InputAutomationModuleData])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (__class__._init_fields self)
    (self.setHashMap (HashMap))
    (setv nameNodeList (document.getElementsByTagName InputAutomationModuleData.NAME))
    (self.logUtil.putF (+ "Number Of Module(s) Specified: " (str (nameNodeList.getLength))) self "Contructor")
    (for [index (range 0 (nameNodeList.getLength))]
      (setv node (nameNodeList.item index))
      (self.add (InputAutomationModuleConfiguration abeClientInformation node)))
    None)
  (defn _constructor1 [self inputAutomationModuleConfigurationList]
    (import java.util.HashMap [HashMap])
    (import java.util.List [List])
    (__class__._init_fields self)
    (self.setHashMap (HashMap))
    (setv size (inputAutomationModuleConfigurationList.size))
    (setv inputAutomationModuleConfiguration None)
    (for [index (range 0 size)]
      (setv inputAutomationModuleConfiguration (inputAutomationModuleConfigurationList.get index))
      (self.add inputAutomationModuleConfiguration))
    None)
  (defn _constructor0 [self]
    (import java.util.HashMap [HashMap])
    (__class__._init_fields self)
    (self.setHashMap (HashMap))
    None)
  (defn add [self inputAutomationModuleConfiguration]
    (. (self.getHashMap) (put (inputAutomationModuleConfiguration.getClassName) inputAutomationModuleConfiguration))
    None)
  (defn remove [self inputAutomationModuleConfiguration]
    (. (self.getHashMap) (remove (inputAutomationModuleConfiguration.getClassName)))
    None)
  (defn getHashMap [self]
    (import java.util.HashMap [HashMap])
    (return self.hashMap))
  (defn setHashMap [self hashMap]
    (import java.util.HashMap [HashMap])
    (setv self.hashMap hashMap)
    None))

; from java.io.File import File
; from java.io.FileInputStream import FileInputStream
; from java.util.HashMap import HashMap
; from java.util.List import List
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.input.automation.module.InputAutomationModuleData import InputAutomationModuleData
; from org.allbinary.input.automation.module.NewInputAutomationModulesData import NewInputAutomationModulesData
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList

