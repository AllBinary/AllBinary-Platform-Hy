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
; package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
; from javax.swing.tree.DefaultMutableTreeNode import DefaultMutableTreeNode
(import org.allbinary.input.automation.actions.script.ProfileActionScriptNodeInterface [ProfileActionScriptNodeInterface])
(defclass [java_inherited_overloads] GenericProfileActionScript [#* (java_bases DefaultMutableTreeNode ProfileActionScriptNodeInterface)]
  (setv #^ str NAME "Root")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "genericProfileActionJPanel" None))
    (. (vars self) (setdefault "profileActionConditionInterfaceVector" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "genericProfileActionJPanel" (vars self))
      (setv self.genericProfileActionJPanel None))
    (when (not-in "profileActionConditionInterfaceVector" (vars self))
      (setv self.profileActionConditionInterfaceVector None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 2)
        (__class__._constructor2 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor2 [self #^ GenericProfileActionJPanel genericProfileActionJPanel #^ Node node]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionFactory [ProfileActionScriptConditionFactory])
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionData [GenericProfileActionData])
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel [GenericProfileActionJPanel])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (. (super) (__init__ GenericProfileActionScript.NAME))
    (__class__._init_fields self)
    (setv self.genericProfileActionJPanel genericProfileActionJPanel)
    (self.setProfileActionConditionInterfaceVector (BasicArrayListD))
    (setv actionScriptNode (DomSearchHelper.getNode GenericProfileActionData.SCRIPT (node.getChildNodes)))
    (if (is-not actionScriptNode None)
      (do
        (setv nodeList (actionScriptNode.getChildNodes))
        (setv index 0)
        (while (< index (nodeList.getLength))
          (setv actionConditionNode (nodeList.item index))
          (when (= (actionConditionNode.getNodeType) Node.ELEMENT_NODE)
            (self.addCondition (ProfileActionScriptConditionFactory.getInstance actionConditionNode)))
          (+= index 1)))
      (raise (Exception "Profile Action Script Node Null")))
    None)
  (defn _constructor1 [self #^ GenericProfileActionJPanel genericProfileActionJPanel]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel [GenericProfileActionJPanel])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.genericProfileActionJPanel genericProfileActionJPanel)
    (self.setProfileActionConditionInterfaceVector (BasicArrayListD))
    None)
  (defn addCondition [self #^ ProfileActionScriptNodeInterface profileActionScriptNodeInterface]
    (self.logUtil.putF self.commonStrings.START self "addCondition")
    (. (self.getProfileActionConditionInterfaceVector) (add profileActionScriptNodeInterface))
    (self.add profileActionScriptNodeInterface)
    None)
  (defn removeCondition [self #^ ProfileActionScriptNodeInterface profileActionScriptNodeInterface]
    (self.logUtil.putF self.commonStrings.START self "removeCondition")
    (. (self.getProfileActionConditionInterfaceVector) (remove profileActionScriptNodeInterface))
    (self.remove profileActionScriptNodeInterface)
    None)
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (self.logUtil.putF (+ "HashMap: " (if (is-not (setx _js (str hashMap)) None) _js "null")) self "toHashMap()")
    (return hashMap))
  (defn getProfileActionConditionInterfaceVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.profileActionConditionInterfaceVector))
  (defn setProfileActionConditionInterfaceVector [self #^ BasicArrayList profileActionConditionInterfaceVector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv self.profileActionConditionInterfaceVector profileActionConditionInterfaceVector)
    None)
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface [ProfileActionScriptConditionInterface])
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionData [GenericProfileActionData])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (document.createElement GenericProfileActionData.SCRIPT))
    (setv vector (self.getProfileActionConditionInterfaceVector))
    (setv size (vector.size))
    (for [index (range 0 size)]
      (setv profileActionConditionInterface (vector.get index))
      (node.appendChild (profileActionConditionInterface.toXmlNode document)))
    (return node)))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionFactory import ProfileActionScriptConditionFactory
; from org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface import ProfileActionScriptConditionInterface
; from org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionData import GenericProfileActionData
; from org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel import GenericProfileActionJPanel
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList

