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
(defclass InputAutomationModuleConfiguration []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "className" (vars self))
      (setv self.className None))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "inputAutomationModuleInterface" (vars self))
      (setv self.inputAutomationModuleInterface None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 2)
        (__class__._constructor2 self #* args)
      (= (len args) 3)
        (__class__._constructor3 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor0 [self]
    (__class__._init_fields self)
    None)
  (defn _constructor2 [self abeClientInformation node]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.w3c.dom.Node [Node])
    (__class__._init_fields self)
    (self.init abeClientInformation node)
    None)
  (defn _constructor3 [self abeClientInformation name className]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (__class__._init_fields self)
    (self.setName name)
    (self.setClassName className)
    (self.init abeClientInformation)
    None)
  (defn _constructor1 [self inputAutomationModuleInterface]
    (import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface [InputAutomationModuleFactoryInterface])
    (__class__._init_fields self)
    (self.setInputAutomationModuleInterface inputAutomationModuleInterface)
    (self.setClassName (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self.inputAutomationModuleInterface))))
    None)
  (defn init_j2 [self abeClientInformation node]
    (import org.allbinary.business.DynamicObjectData [DynamicObjectData])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.input.automation.InputAutomationData [InputAutomationData])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (setv nodeList (node.getChildNodes))
    (if (is-not nodeList None)
      (do
        (setv classNameNode (DomSearchHelper.getNode DynamicObjectData.NAME nodeList))
        (if (is-not classNameNode None)
          (do
            (self.setClassName (DomNodeHelper.getTextNodeValue classNameNode))
            (self.init abeClientInformation))
          (self.logUtil.putF "Class Node Null" self self.commonStrings.INIT)))
      (self.logUtil.putF (+ (str InputAutomationData.NAME) " Node Has No Children") self "Contructor"))
    None)
  (defn init_j1 [self abeClientInformation]
    (import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface [InputAutomationModuleFactoryInterface])
    (import org.allbinary.logic.system.loader.AbeFactory [AbeFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (try
      (self.logUtil.putF (+ "Name: " (self.getName)) self self.commonStrings.INIT)
      (self.logUtil.putF (+ "ClassName: " self.className) self self.commonStrings.INIT)
      (self.setInputAutomationModuleInterface (. (AbeFactory.getInstance) (getInstance) (getInstance abeClientInformation (self.getClassName))))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.INIT e)
        (raise (RuntimeError))))
    None)
  (defn init [self #* args]
    (setv implementation (__class__.__dict__.get (+ "init_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (init #* args))))
  (defn toDomNode [self document]
    (import org.allbinary.business.DynamicObjectData [DynamicObjectData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.input.automation.module.InputAutomationModuleData [InputAutomationModuleData])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (document.createElement InputAutomationModuleData.NAME))
    (setv classNameNode (ModDomHelper.createTextNode document DynamicObjectData.NAME (self.getClassName)))
    (node.appendChild classNameNode)
    (return node))
  (defn getName [self]
    (return self.name))
  (defn setName [self name]
    (self.logUtil.putF (+ "Name: " name) self "setName")
    (setv self.name name)
    None)
  (defn getClassName [self]
    (return self.className))
  (defn setClassName [self className]
    (self.logUtil.putF (+ "ClassName : " className) self "setClassName")
    (setv self.className className)
    None)
  (defn getInputAutomationModuleInterface [self]
    (import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface [InputAutomationModuleFactoryInterface])
    (return self.inputAutomationModuleInterface))
  (defn setInputAutomationModuleInterface [self inputAutomationModuleInterface]
    (import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface [InputAutomationModuleFactoryInterface])
    (self.logUtil.putF (+ "InputAutomationModuleFactoryInterface : " (str inputAutomationModuleInterface)) self "setInputAutomationModuleInterface")
    (setv self.inputAutomationModuleInterface inputAutomationModuleInterface)
    (self.setName (self.inputAutomationModuleInterface.getName))
    None))

; from javax.xml.bind.annotation.XmlAccessType import XmlAccessType
; from javax.xml.bind.annotation.XmlAccessorType import XmlAccessorType
; from javax.xml.bind.annotation.XmlElement import XmlElement
; from javax.xml.bind.annotation.XmlRootElement import XmlRootElement
; from javax.xml.bind.annotation.XmlType import XmlType
; from org.allbinary.business.DynamicObjectData import DynamicObjectData
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.input.automation.InputAutomationData import InputAutomationData
; from org.allbinary.input.automation.module.InputAutomationModuleData import InputAutomationModuleData
; from org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface import InputAutomationModuleFactoryInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.loader.AbeFactory import AbeFactory
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList

