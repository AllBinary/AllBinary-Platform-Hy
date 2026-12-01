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
; package org.allbinary.input.automation.module.actions.script.condition.processors.output
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.input.automation.module.actions.script.condition.processors.output.BasicProfileActionScriptOutput [BasicProfileActionScriptOutput])
(import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputInterface [ImageActionScriptOutputInterface])
(defclass [java_inherited_overloads] ImageActionScriptOutput [#* (java_bases BasicProfileActionScriptOutput ImageActionScriptOutputInterface)]
  (setv #^ str NAME "Captures")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "saved" False))
    (. (vars self) (setdefault "display" False))
    (. (vars self) (setdefault "imageTypes" None))
    (. (vars self) (setdefault "actionScriptOutputJPanel" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.saved False)
    (setv self.display False)
    (when (not-in "imageTypes" (vars self))
      (setv self.imageTypes None))
    (when (not-in "actionScriptOutputJPanel" (vars self))
      (setv self.actionScriptOutputJPanel None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 0)
        (__class__._constructor0 self #* args))
    None)
  (defn _constructor1 [self node]
    (__class__._java_defaults self)
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputData [ImageActionScriptOutputData])
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputData [ImageActionScriptOutputData])
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputData [ImageActionScriptOutputData])
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputData [ImageActionScriptOutputData])
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageTypes [ImageTypes])
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel [ImageActionScriptOutputJPanel])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (. (super) (__init__ ImageActionScriptOutput.NAME node))
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (setv actionNode (DomSearchHelper.getNode ImageActionScriptOutputData.NAME (node.getChildNodes)))
    (if (is-not actionNode None)
      (do
        (setv nodeList (actionNode.getChildNodes))
        (for [index (range 0 (nodeList.getLength))]
          (setv childNode (nodeList.item index))
          (cond
            (= (. (childNode.getNodeName) (compareTo ImageActionScriptOutputData.SAVE)) 0)
              (do
                (setv booleanString (DomNodeHelper.getTextNodeValue childNode))
                (self.setSaved booleanString))
            (= (. (childNode.getNodeName) (compareTo ImageActionScriptOutputData.DISPLAY)) 0)
              (do
                (setv booleanString (DomNodeHelper.getTextNodeValue childNode))
                (self.setSaved booleanString))
            (= (. (childNode.getNodeName) (compareTo ImageActionScriptOutputData.TYPES)) 0)
              (self.setImageTypes (ImageTypes childNode))
            True
              (raise (Exception "Action Script Output Unknown Node")))))
      (raise (Exception "Action Script Output Node Null")))
    (self.setAllowsChildren False)
    (setv self.actionScriptOutputJPanel (ImageActionScriptOutputJPanel self))
    None)
  (defn _constructor0 [self]
    (__class__._java_defaults self)
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageTypes [ImageTypes])
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel [ImageActionScriptOutputJPanel])
    (. (super) (__init__ ImageActionScriptOutput.NAME))
    (__class__._init_fields self)
    (self.setImageTypes (ImageTypes))
    (self.setAllowsChildren False)
    (setv self.actionScriptOutputJPanel (ImageActionScriptOutputJPanel self))
    None)
  (defn getActionScriptOutputJPanel [self]
    (return self.actionScriptOutputJPanel))
  (defn toHashMap [self]
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputData [ImageActionScriptOutputData])
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputData [ImageActionScriptOutputData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put ImageActionScriptOutputData.DISPLAY (str (java_predicate self "isDisplay")))
    (hashMap.put ImageActionScriptOutputData.SAVE (str (java_predicate self "isSaved")))
    (self.logUtil.putF (+ "HashMap: " (str hashMap)) self "toHashMap()")
    (return hashMap))
  (defn toXmlNode [self document]
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputData [ImageActionScriptOutputData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (java_super_call (super) "toXmlNode" document))
    (setv newNode (ModDomHelper.createNodeWithValueNodes document ImageActionScriptOutputData.NAME (self.toHashMap)))
    (newNode.appendChild (. (self.getImageTypes) (toXmlNode document)))
    (node.appendChild newNode)
    (return node))
  (defn process [self frame]
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputProcessor [ImageActionScriptOutputProcessor])
    (ImageActionScriptOutputProcessor.process self frame)
    None)
  (defn showDialog [self]
    (. (self.actionScriptOutputJPanel.getCapturedImageActionJDialog) (setVisible True))
    None)
  (defn isSaved [self]
    (return self.saved))
  (defn setSaved [self saved]
    (setv self.saved saved)
    None)
  (defn isDisplay [self]
    (return self.display))
  (defn setDisplay [self display]
    (setv self.display display)
    None)
  (defn future_toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append " Is Save: ")
    (stringBuffer.appendboolean (java_predicate self "isSaved"))
    (stringBuffer.append " Is Display: ")
    (stringBuffer.appendboolean (java_predicate self "isDisplay"))
    (stringBuffer.append " ")
    (stringBuffer.append (str (self.getImageTypes)))
    (return (str stringBuffer)))
  (defn log [self]
    (self.logUtil.putF (self.future_toString) self "log")
    None)
  (defn getImageTypes [self]
    (return self.imageTypes))
  (defn setImageTypes [self imageTypes]
    (setv self.imageTypes imageTypes)
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList

