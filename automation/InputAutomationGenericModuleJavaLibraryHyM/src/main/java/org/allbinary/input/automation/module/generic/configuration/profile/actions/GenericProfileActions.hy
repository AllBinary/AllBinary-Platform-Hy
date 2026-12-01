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
; package org.allbinary.input.automation.module.generic.configuration.profile.actions
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(import org.allbinary.data.tree.dom.document.mapping.DomDocumentMappingInterface [DomDocumentMappingInterface])
(defclass GenericProfileActions [#* (java_bases DomNodeInterface DomDocumentMappingInterface)]
  (setv #^ str DEFAULT_PROFILE_ACTIONS_PATH None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.io.file.CommonDataFileStrings [CommonDataFileStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonFileStrings (CommonDataFileStrings.getInstance))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "genericProfileActionsJPanel" (vars self))
      (setv self.genericProfileActionsJPanel None))
    (when (not-in "actionsDefaultListModelHelper" (vars self))
      (setv self.actionsDefaultListModelHelper None))
    (when (not-in "hashMap" (vars self))
      (setv self.hashMap None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 2)
        (__class__._constructor2 self #* args)
      (= (len args) 3)
        (__class__.__jconstructor3 self #* args))
    None)
  (defn __jconstructor3 [self #* args]
    (if (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "GenericProfileActionsJPanel")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "AbPath")))) (or (is (get args 2) None) (isinstance (get args 2) str)))
      (__class__._constructor3_1 self #* args)
      (__class__._constructor3_2 self #* args))
    None)
  (defn _constructor2 [self genericProfileActionsJPanel name]
    (__class__._init_fields self)
    (self.setName name)
    (self.init genericProfileActionsJPanel)
    (self.load)
    None)
  (defn _constructor3_1 [self genericProfileActionsJPanel abPath name]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (__class__._init_fields self)
    (self.setName name)
    (self.init genericProfileActionsJPanel)
    (self.load)
    None)
  (defn _constructor3_2 [self genericProfileActionsJPanel fileInputStream name]
    (import java.io.FileInputStream [FileInputStream])
    (__class__._init_fields self)
    (self.setName name)
    (self.init genericProfileActionsJPanel)
    (self.fileInit fileInputStream)
    None)
  (defn init [self genericProfileActionsJPanel]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.input.automation.module.DefaultListModelHelper [DefaultListModelHelper])
    (self.setGenericProfileActionsJPanel genericProfileActionsJPanel)
    (setv self.actionsDefaultListModelHelper (DefaultListModelHelper))
    (self.setHashMap (HashMap))
    None)
  (defn save [self]
    (import java.io.DataOutputStream [DataOutputStream])
    (import java.io.FileOutputStream [FileOutputStream])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (setv idFile (FileOutputStream (+ (str GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH) (self.getName) (str self.commonFileStrings._XML))))
    (setv idOutData (DataOutputStream idFile))
    (idOutData.writeBytes (XmlDocumentHelper.toString (self.toXmlDoc)))
    None)
  (defn getFile [self name]
    (import java.io.File [File])
    (setv fileName (+ GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH name (str self.commonFileStrings._XML)))
    (return (File fileName)))
  (defn load [self]
    (import java.io.File [File])
    (import java.io.FileInputStream [FileInputStream])
    (setv file (self.getFile (self.getName)))
    (if (java_predicate file "isFile")
      (do
        (setv idFile (FileInputStream file))
        (self.fileInit idFile))
      (self.logUtil.putF (+ "No Profile: " (str (file.getAbsolutePath))) self "Contructor"))
    None)
  (defn fileInit [self fileInputStream]
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsData [GenericProfileActionsData])
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionData [GenericProfileActionData])
    (import java.io.FileInputStream [FileInputStream])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (setv bytes (* [0] 100000))
    (setv length (fileInputStream.read bytes))
    (setv data (. (bytes bytes) (decode)))
    (setv endIndex (data.rfind ">"))
    (setv document (DomDocumentHelper.create (cut data 0 (+ endIndex 1) None)))
    (setv nameNodeList (document.getElementsByTagName GenericProfileActionsData.NAME))
    (self.logUtil.putF (+ "Number Of Profiles Specified: " (str (nameNodeList.getLength))) self "Contructor")
    (for [index (range 0 (nameNodeList.getLength))]
      (setv node (nameNodeList.item index))
      (setv nodeList (node.getChildNodes))
      (if (is-not nodeList None)
        (self.initActions nodeList)
        (raise (Exception (+ (str GenericProfileActionData.NAME) " Name Node Node Children")))))
    (self.logUtil.putF (+ "Loaded: " (str (. (self.getHashMap) (size))) " Configuration Profile Action(s)") self "Contructor")
    (. (self.getDefaultListModelHelper) (initDefaultModelList))
    None)
  (defn initActions [self nodeList]
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionData [GenericProfileActionData])
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction [GenericProfileAction])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (for [index (range 0 (nodeList.getLength))]
      (setv actionNode (nodeList.item index))
      (if (is-not actionNode None)
        (do
          (setv genericConfigurationProfileAction (GenericProfileAction (. (self.getGenericProfileActionsJPanel) (getGenericProfileActionJPanel)) actionNode))
          (. (self.getHashMap) (put (genericConfigurationProfileAction.getName) genericConfigurationProfileAction))
          (. (self.getDefaultListModelHelper) (add (genericConfigurationProfileAction.getName))))
        (raise (Exception (+ (str GenericProfileActionData.NAME) " Node Null")))))
    None)
  (defn getDefaultListModelHelper [self]
    (import org.allbinary.input.automation.module.DefaultListModelHelper [DefaultListModelHelper])
    (return self.actionsDefaultListModelHelper))
  (defn getAction [self string]
    (return (. (self.getHashMap) (get string))))
  (defn add [self name]
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction [GenericProfileAction])
    (setv genericProfileAction (GenericProfileAction name))
    (. (self.getHashMap) (put (genericProfileAction.getName) genericProfileAction))
    (. (self.getDefaultListModelHelper) (add (genericProfileAction.getName)))
    (. (self.getDefaultListModelHelper) (initDefaultModelList))
    (self.save)
    None)
  (defn remove [self name]
    (. (self.getHashMap) (remove name))
    (. (self.getDefaultListModelHelper) (remove name))
    (. (self.getDefaultListModelHelper) (initDefaultModelList))
    (self.save)
    None)
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (self.logUtil.putF (+ "HashMap: " (str hashMap)) self "toHashMap()")
    (return hashMap))
  (defn toXmlNode [self document]
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsData [GenericProfileActionsData])
    (import java.util.Set [Set])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (document.createElement GenericProfileActionsData.NAME))
    (setv set (. (self.getHashMap) (keySet)))
    (setv actionNameArray (set.toArray))
    (setv size (len actionNameArray))
    (for [index (range 0 size)]
      (setv nextActionName (get actionNameArray index))
      (setv nextGenericProfileAction (self.getAction nextActionName))
      (node.appendChild (nextGenericProfileAction.toXmlNode document)))
    (return node))
  (defn toXmlDoc [self]
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv document (DomDocumentHelper.create))
    (setv node (self.toXmlNode document))
    (document.appendChild node)
    (return document))
  (defn getGenericProfileActionsJPanel [self]
    (return self.genericProfileActionsJPanel))
  (defn setGenericProfileActionsJPanel [self genericProfileActionsJPanel]
    (setv self.genericProfileActionsJPanel genericProfileActionsJPanel)
    None)
  (defn getHashMap [self]
    (import java.util.HashMap [HashMap])
    (return self.hashMap))
  (defn setHashMap [self hashMap]
    (import java.util.HashMap [HashMap])
    (setv self.hashMap hashMap)
    None)
  (defn getName [self]
    (return self.name))
  (defn setName [self name]
    (setv self.name name)
    None))

; from java.io.DataOutputStream import DataOutputStream
; from java.io.File import File
; from java.io.FileInputStream import FileInputStream
; from java.io.FileOutputStream import FileOutputStream
; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.allbinary.input.automation.module.DefaultListModelHelper import DefaultListModelHelper
; from org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles import GenericProfiles
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.file.CommonDataFileStrings import CommonDataFileStrings
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList
(defn _GenericProfileActions_DEFAULT_PROFILE_ACTIONS_PATH []
  (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles [GenericProfiles])
  (return (+ (str GenericProfiles.DEFAULT_PROFILES_PATH) "actions/")))

(lazy_static GenericProfileActions "DEFAULT_PROFILE_ACTIONS_PATH" _GenericProfileActions_DEFAULT_PROFILE_ACTIONS_PATH)

