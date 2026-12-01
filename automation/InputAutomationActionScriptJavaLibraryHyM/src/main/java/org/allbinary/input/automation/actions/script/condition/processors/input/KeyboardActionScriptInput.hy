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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.input.automation.actions.script.condition.processors.input.BasicProfileActionScriptInput [BasicProfileActionScriptInput])
(import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputInterface [KeyboardActionScriptInputInterface])
(defclass [java_inherited_overloads] KeyboardActionScriptInput [#* (java_bases BasicProfileActionScriptInput KeyboardActionScriptInputInterface)]
  (setv #^ str NAME "Keyboard")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "keyArray" None))
    (. (vars self) (setdefault "keyboardActionScriptInputJPanel" None))
    (. (vars self) (setdefault "press" False))
    (. (vars self) (setdefault "release" False))
    (. (vars self) (setdefault "delayBetweenKeys" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.input.KeySingletonFactory [KeySingletonFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.keyArray [(KeySingletonFactory.getInstance 48)])
    (when (not-in "keyboardActionScriptInputJPanel" (vars self))
      (setv self.keyboardActionScriptInputJPanel None))
    (when (not-in "press" (vars self))
      (setv self.press False))
    (when (not-in "release" (vars self))
      (setv self.release False))
    (when (not-in "delayBetweenKeys" (vars self))
      (setv self.delayBetweenKeys 0))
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
    (import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputData [KeyboardActionScriptInputData])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputData [KeyboardActionScriptInputData])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputData [KeyboardActionScriptInputData])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputData [KeyboardActionScriptInputData])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputData [KeyboardActionScriptInputData])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel [KeyboardActionScriptInputJPanel])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (. (super) (__init__ KeyboardActionScriptInput.NAME node))
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (setv actionNode (DomSearchHelper.getNode KeyboardActionScriptInputData.NAME (node.getChildNodes)))
    (if (is-not actionNode None)
      (do
        (setv nodeList (actionNode.getChildNodes))
        (setv vector (BasicArrayListD))
        (for [index (range 0 (nodeList.getLength))]
          (setv childNode (nodeList.item index))
          (cond
            (. (childNode.getNodeName) (startsWith KeyboardActionScriptInputData.KEY))
              (do
                (setv keyString (DomNodeHelper.getTextNodeValue childNode))
                (vector.add (str keyString)))
            (= (. (childNode.getNodeName) (compareTo KeyboardActionScriptInputData.DELAY_BETWEEN_KEYS)) 0)
              (do
                (setv time (DomNodeHelper.getTextNodeValue childNode))
                (self.setDelayBetweenKeys (int (str time))))
            (= (. (childNode.getNodeName) (compareTo KeyboardActionScriptInputData.PRESS)) 0)
              (do
                (setv value (DomNodeHelper.getTextNodeValue childNode))
                (self.setPress (str value)))
            (= (. (childNode.getNodeName) (compareTo KeyboardActionScriptInputData.RELEASE)) 0)
              (do
                (setv value (DomNodeHelper.getTextNodeValue childNode))
                (self.setRelease (str value)))
            True
              (raise (Exception "Action Script Input Unknown Node"))))
        (self.setKeyArray (vector.toArrayType (* [None] (vector.size)))))
      (raise (Exception "Action Script Input Node Null")))
    (self.setAllowsChildren False)
    (when (and (not (java_predicate self "isPress")) (not (java_predicate self "isRelease")))
      (self.setNormal))
    (setv self.keyboardActionScriptInputJPanel (KeyboardActionScriptInputJPanel self))
    None)
  (defn _constructor0 [self]
    (__class__._java_defaults self)
    (import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel [KeyboardActionScriptInputJPanel])
    (. (super) (__init__ KeyboardActionScriptInput.NAME))
    (__class__._init_fields self)
    (when (and (not (java_predicate self "isPress")) (not (java_predicate self "isRelease")))
      (self.setNormal))
    (self.setAllowsChildren False)
    (self.setTime 120)
    (setv self.keyboardActionScriptInputJPanel (KeyboardActionScriptInputJPanel self))
    None)
  (defn getDelayBetweenKeys [self]
    (return self.delayBetweenKeys))
  (defn setDelayBetweenKeys [self delayBetweenKeys]
    (setv self.delayBetweenKeys delayBetweenKeys)
    None)
  (defn isPress [self]
    (return self.press))
  (defn setPress [self press]
    (setv self.press press)
    None)
  (defn isRelease [self]
    (return self.release))
  (defn setRelease [self release]
    (setv self.release release)
    None)
  (defn isNormal [self]
    (return (and (java_predicate self "isRelease") (java_predicate self "isPress"))))
  (defn setNormal [self]
    (self.setPress True)
    (self.setRelease True)
    None)
  (defn getKeyArray [self]
    (return self.keyArray))
  (defn setKeyArray [self keyArray]
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (when (is-not keyArray None)
      (self.logUtil.putF (+ (. (CommonLabels.getInstance) START) (len keyArray)) self "setKeyArray"))
    (setv self.keyArray keyArray)
    None)
  (defn showDialog [self]
    (. (self.keyboardActionScriptInputJPanel.getKeyActionJDialog) (setVisible True))
    None)
  (defn getText_j0 [self]
    (return (self.getText (self.getKeyArray))))
  (defn setText [self text]
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (self.logUtil.putF (+ (str (. (CommonLabels.getInstance) START)) text) self "setText")
    (setv integerArray (self.integerArrayValue text))
    (self.setKeyArray integerArray)
    None)
  (defn [staticmethod] getText_j1 [integerArray]
    (import org.allbinary.input.KeyUtil [KeyUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv index 0)
    (setv stringBuffer (StringMaker))
    (while (< index (len integerArray))
      (setv nextInteger (get integerArray index))
      (if (KeyUtil.isNormallyDisplayed nextInteger)
        (stringBuffer.append (KeyEvent.getKeyText nextInteger))
        (stringBuffer.append (+ "&#" (str nextInteger) ";")))
      (+= index 1))
    (return (str stringBuffer)))
  (defn getText [self #* args]
    (setv implementation (__class__.__dict__.get (+ "getText_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getText #* args))))
  (defn integerArrayValue [self text]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.input.KeySingletonFactory [KeySingletonFactory])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (self.logUtil.putF (+ (str (. (CommonLabels.getInstance) START)) text) self "integerArrayValue")
    (setv vector (BasicArrayListD))
    (setv index 0)
    (while (< index (len text))
      (setv aChar (get text index))
      (when (= aChar "&")
        (when (= (get text (+ index 1)) "#")
          (setv endIndex (text.find ";" (+ index 1)))
          (when (!= endIndex (- 1))
            (setv nextCharString (cut text (+ index 2) endIndex None))
            (self.logUtil.putF (+ (str (. (CommonLabels.getInstance) NEXT)) " Char String: " nextCharString) self "integerArrayValue")
            (vector.add (str (cut nextCharString index (len nextCharString) None)))
            (setv index (+ index (len nextCharString) 3))
            (continue))))
      (vector.add (. (KeySingletonFactory.getHashtable) (get (str aChar))))
      (+= index 1))
    (setv integerArray (vector.toArrayType (* [None] (vector.size))))
    (return integerArray))
  (defn toHashMap [self]
    (import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputData [KeyboardActionScriptInputData])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputData [KeyboardActionScriptInputData])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputData [KeyboardActionScriptInputData])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputData [KeyboardActionScriptInputData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (for [index (range 0 (len (self.getKeyArray)))]
      (hashMap.put (+ KeyboardActionScriptInputData.KEY index) (str (get (self.getKeyArray) index))))
    (hashMap.put KeyboardActionScriptInputData.DELAY_BETWEEN_KEYS (str (self.getDelayBetweenKeys)))
    (hashMap.put KeyboardActionScriptInputData.PRESS (str (java_predicate self "isPress")))
    (hashMap.put KeyboardActionScriptInputData.RELEASE (str (java_predicate self "isRelease")))
    (self.logUtil.putF (+ "HashMap: " (str hashMap)) self "toHashMap()")
    (return hashMap))
  (defn toXmlNode [self document]
    (import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputData [KeyboardActionScriptInputData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (java_super_call (super) "toXmlNode" document))
    (node.appendChild (ModDomHelper.createNodeWithValueNodes document KeyboardActionScriptInputData.NAME (self.toHashMap)))
    (return node))
  (defn process [self frame]
    (import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardInputAutomationProcessor [KeyboardInputAutomationProcessor])
    (KeyboardInputAutomationProcessor.process self)
    None)
  (defn log [self]
    (self.logUtil.putF (str self) self "log")
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (java_super_call (super) "toString"))
    (stringBuffer.append " Text: ")
    (stringBuffer.append (self.getText))
    (stringBuffer.append " isPress: ")
    (stringBuffer.appendboolean (java_predicate self "isPress"))
    (stringBuffer.append " isRelease: ")
    (stringBuffer.appendboolean (java_predicate self "isRelease"))
    (stringBuffer.append " Between Key Delay: ")
    (stringBuffer.appendint (self.getDelayBetweenKeys))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from java.awt.event.KeyEvent import KeyEvent
; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.input.KeySingletonFactory import KeySingletonFactory
; from org.allbinary.input.KeyUtil import KeyUtil
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList

