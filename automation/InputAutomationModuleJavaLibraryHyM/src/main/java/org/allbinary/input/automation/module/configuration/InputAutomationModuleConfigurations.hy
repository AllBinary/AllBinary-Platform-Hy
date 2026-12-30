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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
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
  (defn _constructor2_1 [self #^ AbeClientInformationInterface abeClientInformation #^ File file]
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
    (setv data (java_new_string bytes))
    (setv endIndex (data.rfind ">"))
    (setv document ((getattr DomDocumentHelper "create_j1_2" DomDocumentHelper.create) (java_substring data 0 (if (and (<= (setx _jw (+ endIndex 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))
    (setv nodeList (document.getElementsByTagName NewInputAutomationModulesData.NAME))
    (when (> (nodeList.getLength) 0)
      (setv nameNodeList (document.getElementsByTagName InputAutomationModuleData.NAME))
      (self.logUtil.putF (+ "Number Of Module(s) Specified: " (java_str (nameNodeList.getLength))) self "Contructor")
      (setv index 0)
      (while (< index (nameNodeList.getLength))
        (setv node (nameNodeList.item index))
        (self.add (InputAutomationModuleConfiguration abeClientInformation node))
        (+= index 1)))
    None)
  (defn _constructor2_2 [self #^ AbeClientInformationInterface abeClientInformation #^ Document document]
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
    (self.logUtil.putF (+ "Number Of Module(s) Specified: " (java_str (nameNodeList.getLength))) self "Contructor")
    (setv index 0)
    (while (< index (nameNodeList.getLength))
      (setv node (nameNodeList.item index))
      (self.add (InputAutomationModuleConfiguration abeClientInformation node))
      (+= index 1))
    None)
  (defn _constructor1 [self #^ (get List InputAutomationModuleConfiguration) inputAutomationModuleConfigurationList]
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
  (defn add [self #^ InputAutomationModuleConfiguration inputAutomationModuleConfiguration]
    (. (self.getHashMap) (put (inputAutomationModuleConfiguration.getClassName) inputAutomationModuleConfiguration))
    None)
  (defn remove [self #^ InputAutomationModuleConfiguration inputAutomationModuleConfiguration]
    (. (self.getHashMap) (remove (inputAutomationModuleConfiguration.getClassName)))
    None)
  (defn getHashMap [self]
    (import java.util.HashMap [HashMap])
    (return self.hashMap))
  (defn setHashMap [self #^ HashMap hashMap]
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

