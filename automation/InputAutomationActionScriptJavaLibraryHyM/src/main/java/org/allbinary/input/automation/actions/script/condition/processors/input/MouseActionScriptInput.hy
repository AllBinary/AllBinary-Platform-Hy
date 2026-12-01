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
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.input.automation.actions.script.condition.processors.input.BasicProfileActionScriptInput [BasicProfileActionScriptInput])
(import org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputInterface [MouseActionScriptInputInterface])
(defclass [java_inherited_overloads] MouseActionScriptInput [#* (java_bases BasicProfileActionScriptInput MouseActionScriptInputInterface)]
  (setv #^ str NAME "Mouse")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "point" None))
    (. (vars self) (setdefault "buttons" 0))
    (. (vars self) (setdefault "mouseActionScriptInputJPanel" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "point" (vars self))
      (setv self.point None))
    (when (not-in "buttons" (vars self))
      (setv self.buttons 0))
    (when (not-in "mouseActionScriptInputJPanel" (vars self))
      (setv self.mouseActionScriptInputJPanel None))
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
    (import org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputData [MouseActionScriptInputData])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputData [MouseActionScriptInputData])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputData [MouseActionScriptInputData])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputData [MouseActionScriptInputData])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputData [MouseActionScriptInputData])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel [MouseActionScriptInputJPanel])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (. (super) (__init__ MouseActionScriptInput.NAME node))
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (setv self.point (Point))
    (setv actionNode (DomSearchHelper.getNode MouseActionScriptInputData.NAME (node.getChildNodes)))
    (if (is-not actionNode None)
      (do
        (setv nodeList (actionNode.getChildNodes))
        (for [index (range 0 (nodeList.getLength))]
          (setv childNode (nodeList.item index))
          (cond
            (= (. (childNode.getNodeName) (compareTo MouseActionScriptInputData.BUTTONS)) 0)
              (do
                (setv buttons (DomNodeHelper.getTextNodeValue childNode))
                (self.setButtonClicks (int (str buttons))))
            (= (. (childNode.getNodeName) (compareTo MouseActionScriptInputData.MOVE)) 0)
              (do
                (setv mouseXNode (DomSearchHelper.getNode MouseActionScriptInputData.MOVE_X (childNode.getChildNodes)))
                (setv mouseXString (DomNodeHelper.getTextNodeValue mouseXNode))
                (setv mouseXInteger (str mouseXString))
                (setv mouseYNode (DomSearchHelper.getNode MouseActionScriptInputData.MOVE_Y (childNode.getChildNodes)))
                (setv mouseYString (DomNodeHelper.getTextNodeValue mouseYNode))
                (setv mouseYInteger (str mouseYString))
                (setv newPoint (Point (int mouseXInteger) (int mouseYInteger)))
                (self.setPoint newPoint))
            True
              (raise (Exception "Action Script Input Unknown Node")))))
      (raise (Exception "Action Script Input Node Null")))
    (self.setAllowsChildren False)
    (setv self.mouseActionScriptInputJPanel (MouseActionScriptInputJPanel self))
    None)
  (defn _constructor0 [self]
    (__class__._java_defaults self)
    (import org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel [MouseActionScriptInputJPanel])
    (. (super) (__init__ MouseActionScriptInput.NAME))
    (__class__._init_fields self)
    (setv self.point (Point))
    (self.setAllowsChildren False)
    (setv self.mouseActionScriptInputJPanel (MouseActionScriptInputJPanel self))
    None)
  (defn setPoint [self point]
    (setv self.point point)
    None)
  (defn getPoint [self]
    (return self.point))
  (defn getButtonClicks [self]
    (return self.buttons))
  (defn setButtonClicks [self buttons]
    (setv self.buttons buttons)
    None)
  (defn showDialog [self]
    (. (self.mouseActionScriptInputJPanel.getMouseActionJDialog) (setVisible True))
    None)
  (defn toHashMap [self]
    (import org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputData [MouseActionScriptInputData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put MouseActionScriptInputData.BUTTONS (str (self.getButtonClicks)))
    (self.logUtil.putF (+ "HashMap: " (str hashMap)) self "toHashMap()")
    (return hashMap))
  (defn toXmlNode [self document]
    (import org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputData [MouseActionScriptInputData])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputData [MouseActionScriptInputData])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputData [MouseActionScriptInputData])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputData [MouseActionScriptInputData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (java_super_call (super) "toXmlNode" document))
    (setv mouseNode (ModDomHelper.createNodeWithValueNodes document MouseActionScriptInputData.NAME (self.toHashMap)))
    (node.appendChild mouseNode)
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put MouseActionScriptInputData.MOVE_X (str (. (self.getPoint) x)))
    (hashMap.put MouseActionScriptInputData.MOVE_Y (str (. (self.getPoint) y)))
    (mouseNode.appendChild (ModDomHelper.createNodeWithValueNodes document MouseActionScriptInputData.MOVE hashMap))
    (return node))
  (defn process [self frame]
    (import org.allbinary.input.automation.actions.script.condition.processors.input.MouseInputAutomationProcessor [MouseInputAutomationProcessor])
    (MouseInputAutomationProcessor.process self)
    None)
  (defn log [self]
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv buttonStringBuffer (StringMaker))
    (buttonStringBuffer.append "1: ")
    (setv booleanFactory (BooleanFactory.getInstance))
    (if (!= (& (self.getButtonClicks) InputEvent.BUTTON1_MASK) 0)
      (buttonStringBuffer.append booleanFactory.TRUE_STRING)
      (buttonStringBuffer.append booleanFactory.FALSE_STRING))
    (buttonStringBuffer.append " 2: ")
    (if (!= (& (self.getButtonClicks) InputEvent.BUTTON2_MASK) 0)
      (buttonStringBuffer.append booleanFactory.TRUE_STRING)
      (buttonStringBuffer.append booleanFactory.FALSE_STRING))
    (buttonStringBuffer.append " 3: ")
    (if (!= (& (self.getButtonClicks) InputEvent.BUTTON3_MASK) 0)
      (buttonStringBuffer.append booleanFactory.TRUE_STRING)
      (buttonStringBuffer.append booleanFactory.FALSE_STRING))
    (self.logUtil.putF (+ "Input Type: " (. (self.getInputRobotInterface) (getName)) " Point: " (str (self.getPoint)) " Buttons Clicked: " (str buttonStringBuffer)) self "log")
    None))

; from java.awt.Point import Point
; from java.awt.event.InputEvent import InputEvent
; from java.util.HashMap import HashMap
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList

