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
; package org.allbinary.input.automation.actions.script.condition
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.input.automation.actions.script.condition.BasicProfileActionScriptCondition [BasicProfileActionScriptCondition])
(import org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionInterface [AlwaysActionScriptConditionInterface])
(defclass [java_inherited_overloads] AlwaysActionScriptCondition [#* (java_bases BasicProfileActionScriptCondition AlwaysActionScriptConditionInterface)]
  (setv #^ str NAME "Always On/Off")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "alwaysActionScriptConditionJPanel" None))
    (. (vars self) (setdefault "isOn" False))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "alwaysActionScriptConditionJPanel" (vars self))
      (setv self.alwaysActionScriptConditionJPanel None))
    (when (not-in "isOn" (vars self))
      (setv self.isOn False))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 0)
        (__class__._constructor0 self #* args))
    None)
  (defn _constructor1 [self #^ Node node]
    (__class__._java_defaults self)
    (import org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionData [AlwaysActionScriptConditionData])
    (import org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionData [AlwaysActionScriptConditionData])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (. (super) (__init__ AlwaysActionScriptCondition.NAME node))
    (__class__._init_fields self)
    (setv actionNode (DomSearchHelper.getNode AlwaysActionScriptConditionData.NAME (node.getChildNodes)))
    (if (is-not actionNode None)
      (do
        (setv nodeList (actionNode.getChildNodes))
        (for [index (range 0 (nodeList.getLength))]
          (setv childNode (nodeList.item index))
          (if (= (java_compare_to (childNode.getNodeName) AlwaysActionScriptConditionData.IS_ON) 0)
            (do
              (setv booleanString (DomNodeHelper.getTextNodeValue childNode))
              (self.setIsOn booleanString))
            (raise (Exception "Action Script Condition Unknown Node")))))
      (raise (Exception "Action Script Condition Node Null")))
    (self.init)
    None)
  (defn _constructor0 [self]
    (__class__._java_defaults self)
    (. (super) (__init__ AlwaysActionScriptCondition.NAME))
    (__class__._init_fields self)
    (self.init)
    None)
  (defn init [self]
    (import org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionJPanel [AlwaysActionScriptConditionJPanel])
    (setv self.alwaysActionScriptConditionJPanel (AlwaysActionScriptConditionJPanel self))
    None)
  (defn isIsOn [self]
    (return self.isOn))
  (defn setIsOn [self #^ bool isOn]
    (setv self.isOn isOn)
    None)
  (defn showDialog [self]
    (. (self.alwaysActionScriptConditionJPanel.getAlwaysActionJDialog) (setVisible True))
    None)
  (defn toHashMap [self]
    (import org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionData [AlwaysActionScriptConditionData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put AlwaysActionScriptConditionData.IS_ON (java_str (java_predicate self "isIsOn")))
    (self.logUtil.putF (+ "HashMap: " (if (is-not (setx _js (str hashMap)) None) _js "null")) self "toHashMap()")
    (return hashMap))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionData [AlwaysActionScriptConditionData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (java_super_call (super) "toXmlNode" document))
    (node.appendChild ((getattr ModDomHelper "createNodeWithValueNodes_j3_1" ModDomHelper.createNodeWithValueNodes) document AlwaysActionScriptConditionData.NAME (self.toHashMap)))
    (return node))
  (defn shouldProcess [self #^ int frame]
    (when (java_predicate self "isIsOn")
      (return (java_super_call (super) "shouldProcess" frame)))
    (return False))
  (defn log [self]
    (self.logUtil.putF (+ "Is On: " (java_str (java_predicate self "isIsOn"))) self "log")
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList

