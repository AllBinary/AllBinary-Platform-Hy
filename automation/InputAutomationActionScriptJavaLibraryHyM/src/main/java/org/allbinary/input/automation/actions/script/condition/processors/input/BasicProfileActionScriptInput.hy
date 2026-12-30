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
; package org.allbinary.input.automation.actions.script.condition.processors.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.input.automation.actions.script.condition.processors.BasicProfileActionScriptProcessor [BasicProfileActionScriptProcessor])
(import org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputInterface [ProfileActionScriptInputInterface])
(defclass [java_inherited_overloads] BasicProfileActionScriptInput [#* (java_bases BasicProfileActionScriptProcessor ProfileActionScriptInputInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "inputRobotInterface" None))
    (. (vars self) (setdefault "time" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "inputRobotInterface" (vars self))
      (setv self.inputRobotInterface None))
    (when (not-in "time" (vars self))
      (setv self.time 0))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 2)
        (__class__._constructor2 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor2 [self #^ str label #^ Node node]
    (__class__._java_defaults self)
    (import org.allbinary.input.automation.actions.script.condition.processors.input.GenericProfileActionScriptInputData [GenericProfileActionScriptInputData])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.GenericProfileActionScriptInputData [GenericProfileActionScriptInputData])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.allbinary.input.automation.robot.InputRobotFactory [InputRobotFactory])
    (import org.w3c.dom.Node [Node])
    (. (super) (__init__ label node))
    (__class__._init_fields self)
    (self.logUtil.putF (+ (if (is-not self.commonStrings.START None) self.commonStrings.START "null") (if (is-not label None) label "null")) self self.commonStrings.CONSTRUCTOR)
    (setv actionNode (DomSearchHelper.getNode GenericProfileActionScriptInputData.TYPE (node.getChildNodes)))
    (setv inputTypeString (DomNodeHelper.getTextNodeValue actionNode))
    (setv timeNode (DomSearchHelper.getNodeNoThrow GenericProfileActionScriptInputData.DELAY (node.getChildNodes)))
    (if (is-not timeNode None)
      (do
        (setv delayString (DomNodeHelper.getTextNodeValue timeNode))
        (self.setTime (int (int delayString))))
      (self.setTime 0))
    (self.setInputRobotInterface (. (InputRobotFactory.getInstance) (get inputTypeString)))
    None)
  (defn _constructor1 [self #^ str label]
    (__class__._java_defaults self)
    (import java.util.Iterator [Iterator])
    (import java.util.Set [Set])
    (import org.allbinary.input.automation.robot.InputRobotFactory [InputRobotFactory])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (. (super) (__init__ label))
    (__class__._init_fields self)
    (self.logUtil.putF (+ (if (is-not self.commonStrings.START None) self.commonStrings.START "null") (if (is-not label None) label "null")) self self.commonStrings.CONSTRUCTOR)
    (setv inputRobotFactory (InputRobotFactory.getInstance))
    (setv hashtable (inputRobotFactory.get))
    (setv set (hashtable.keySet))
    (setv iterator (set.iterator))
    (self.setInputRobotInterface (inputRobotFactory.get (iterator.next)))
    (self.setTime 0)
    None)
  (defn getTime [self]
    (return self.time))
  (defn setTime [self #^ int time]
    (setv self.time time)
    None)
  (defn BasicProfileActionScriptInput_toHashMap [self]
    (import org.allbinary.input.automation.actions.script.condition.processors.input.GenericProfileActionScriptInputData [GenericProfileActionScriptInputData])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.GenericProfileActionScriptInputData [GenericProfileActionScriptInputData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put GenericProfileActionScriptInputData.TYPE (. (self.getInputRobotInterface) (getName)))
    (hashMap.put GenericProfileActionScriptInputData.DELAY (java_str (self.getTime)))
    (self.logUtil.putF (+ "HashMap: " (if (is-not (setx _js (str hashMap)) None) _js "null")) self "toHashMap()")
    (return hashMap))
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.input.automation.actions.script.condition.processors.input.GenericProfileActionScriptInputData [GenericProfileActionScriptInputData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node ((getattr ModDomHelper "createNodeWithValueNodes_j3_1" ModDomHelper.createNodeWithValueNodes) document GenericProfileActionScriptInputData.NAME (self.BasicProfileActionScriptInput_toHashMap)))
    (return node))
  (defn setInputRobotInterface [self #^ InputRobotInterface inputRobotInterface]
    (import org.allbinary.input.automation.robot.InputRobotInterface [InputRobotInterface])
    (setv self.inputRobotInterface inputRobotInterface)
    None)
  (defn getInputRobotInterface [self]
    (import org.allbinary.input.automation.robot.InputRobotInterface [InputRobotInterface])
    (return self.inputRobotInterface))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (java_super_call (super) "toString"))
    (stringBuffer.append " Input Type: ")
    (if (is-not (self.getInputRobotInterface) None)
      (stringBuffer.append (. (self.getInputRobotInterface) (getName)))
      (stringBuffer.append (. (StringUtil.getInstance) NULL_STRING)))
    (stringBuffer.append " Time: ")
    (stringBuffer.appendlong (self.getTime))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from java.util.HashMap import HashMap
; from java.util.Iterator import Iterator
; from java.util.Set import Set
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.input.automation.robot.InputRobotFactory import InputRobotFactory
; from org.allbinary.input.automation.robot.InputRobotInterface import InputRobotInterface
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

