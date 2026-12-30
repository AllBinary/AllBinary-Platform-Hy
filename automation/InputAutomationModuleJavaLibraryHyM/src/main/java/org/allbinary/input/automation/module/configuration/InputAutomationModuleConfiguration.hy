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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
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
  (defn _constructor2 [self #^ AbeClientInformationInterface abeClientInformation #^ Node node]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.w3c.dom.Node [Node])
    (__class__._init_fields self)
    (self.init abeClientInformation node)
    None)
  (defn _constructor3 [self #^ AbeClientInformationInterface abeClientInformation #^ str name #^ str className]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (__class__._init_fields self)
    (self.setName name)
    (self.setClassName className)
    (self.init abeClientInformation)
    None)
  (defn _constructor1 [self #^ InputAutomationModuleFactoryInterface inputAutomationModuleInterface]
    (import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface [InputAutomationModuleFactoryInterface])
    (__class__._init_fields self)
    (self.setInputAutomationModuleInterface inputAutomationModuleInterface)
    (self.setClassName (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self.inputAutomationModuleInterface))))
    None)
  (defn init_j2 [self #^ AbeClientInformationInterface abeClientInformation #^ Node node]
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
      (self.logUtil.putF (+ (if (is-not InputAutomationData.NAME None) InputAutomationData.NAME "null") " Node Has No Children") self "Contructor"))
    None)
  (defn init_j1 [self #^ AbeClientInformationInterface abeClientInformation]
    (import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface [InputAutomationModuleFactoryInterface])
    (import org.allbinary.logic.system.loader.AbeFactory [AbeFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (try
      (self.logUtil.putF (+ "Name: " (if (is-not (setx _js (self.getName)) None) _js "null")) self self.commonStrings.INIT)
      (self.logUtil.putF (+ "ClassName: " (if (is-not self.className None) self.className "null")) self self.commonStrings.INIT)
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
  (defn toDomNode [self #^ Document document]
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
  (defn setName [self #^ str name]
    (self.logUtil.putF (+ "Name: " (if (is-not name None) name "null")) self "setName")
    (setv self.name name)
    None)
  (defn getClassName [self]
    (return self.className))
  (defn setClassName [self #^ str className]
    (self.logUtil.putF (+ "ClassName : " (if (is-not className None) className "null")) self "setClassName")
    (setv self.className className)
    None)
  (defn getInputAutomationModuleInterface [self]
    (import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface [InputAutomationModuleFactoryInterface])
    (return self.inputAutomationModuleInterface))
  (defn setInputAutomationModuleInterface [self #^ InputAutomationModuleFactoryInterface inputAutomationModuleInterface]
    (import org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface [InputAutomationModuleFactoryInterface])
    (self.logUtil.putF (+ "InputAutomationModuleFactoryInterface : " (java_str inputAutomationModuleInterface)) self "setInputAutomationModuleInterface")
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

