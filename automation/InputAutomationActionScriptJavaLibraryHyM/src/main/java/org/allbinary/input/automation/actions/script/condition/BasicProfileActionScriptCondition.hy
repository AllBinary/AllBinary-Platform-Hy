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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.input.automation.actions.script.ProfileActionScriptItem [ProfileActionScriptItem])
(import org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface [ProfileActionScriptConditionInterface])
(defclass [java_inherited_overloads] BasicProfileActionScriptCondition [#* (java_bases ProfileActionScriptItem ProfileActionScriptConditionInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "profileActionProcessorInterfaceVector" None))
    (. (vars self) (setdefault "profileActionConditionInterfaceVector" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "profileActionProcessorInterfaceVector" (vars self))
      (setv self.profileActionProcessorInterfaceVector None))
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
  (defn _constructor2 [self #^ str label #^ Node node]
    (__class__._java_defaults self)
    (import org.allbinary.input.automation.actions.script.condition.GenericProfileActionScriptConditionData [GenericProfileActionScriptConditionData])
    (import org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionFactory [ProfileActionScriptConditionFactory])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.GenericProfileActionScriptInputData [GenericProfileActionScriptInputData])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputFactory [ProfileActionScriptInputFactory])
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.GenericProfileActionScriptOutputData [GenericProfileActionScriptOutputData])
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.ProfileActionScriptOutputFactory [ProfileActionScriptOutputFactory])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (. (super) (__init__ label node))
    (__class__._init_fields self)
    (self.init)
    (setv nodeList (node.getChildNodes))
    (setv index 0)
    (while (< index (nodeList.getLength))
      (setv actionItemNode (nodeList.item index))
      (when (= (actionItemNode.getNodeType) Node.ELEMENT_NODE)
        (cond
          (= (java_compare_to (actionItemNode.getNodeName) GenericProfileActionScriptConditionData.NAME) 0)
            (self.addCondition (ProfileActionScriptConditionFactory.getInstance actionItemNode))
          (= (java_compare_to (actionItemNode.getNodeName) GenericProfileActionScriptInputData.NAME) 0)
            (self.addProcessor (ProfileActionScriptInputFactory.getInstance actionItemNode))
          (= (java_compare_to (actionItemNode.getNodeName) GenericProfileActionScriptOutputData.NAME) 0)
            (self.addProcessor (ProfileActionScriptOutputFactory.getInstance actionItemNode))))
      (+= index 1))
    None)
  (defn addProcessorNodes [self #^ Node node]
    (import org.allbinary.input.automation.actions.script.condition.processors.input.GenericProfileActionScriptInputData [GenericProfileActionScriptInputData])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputFactory [ProfileActionScriptInputFactory])
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.GenericProfileActionScriptOutputData [GenericProfileActionScriptOutputData])
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.ProfileActionScriptOutputFactory [ProfileActionScriptOutputFactory])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (setv nodeList (node.getChildNodes))
    (setv index 0)
    (while (< index (nodeList.getLength))
      (setv processorActionItemNode (nodeList.item index))
      (cond
        (= (java_compare_to (processorActionItemNode.getNodeName) GenericProfileActionScriptInputData.NAME) 0)
          (self.addProcessor (ProfileActionScriptInputFactory.getInstance processorActionItemNode))
        (= (java_compare_to (processorActionItemNode.getNodeName) GenericProfileActionScriptOutputData.NAME) 0)
          (self.addProcessor (ProfileActionScriptOutputFactory.getInstance processorActionItemNode)))
      (+= index 1))
    None)
  (defn _constructor1 [self #^ str label]
    (__class__._java_defaults self)
    (. (super) (__init__ label))
    (__class__._init_fields self)
    (self.init)
    None)
  (defn init [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (self.setProfileActionProcessorInterfaceVector (BasicArrayListD))
    (self.setProfileActionConditionInterfaceVector (BasicArrayListD))
    (. (self.getJPopupMenu) (add (self.getConditionJPopupMenu)))
    (. (self.getJPopupMenu) (add (self.getInputJPopupMenu)))
    (. (self.getJPopupMenu) (add (self.getOutputJPopupMenu)))
    None)
  (defn getConditionJPopupMenu [self]
    (setv jMenu (JMenu self.NEW_CONDITION))
    (setv jMenuItemColorAt (JMenuItem self.NEW_COLOR_AT))
    (setv jMenuItemAlways (JMenuItem self.NEW_ALWAYS))
    (setv jMenuItemTimeInterval (JMenuItem self.NEW_TIME_INTERVAL))
    (jMenuItemColorAt.addActionListener self)
    (jMenuItemAlways.addActionListener self)
    (jMenuItemTimeInterval.addActionListener self)
    (jMenu.add jMenuItemColorAt)
    (jMenu.add jMenuItemAlways)
    (jMenu.add jMenuItemTimeInterval)
    (return jMenu))
  (defn getInputJPopupMenu [self]
    (setv jMenu (JMenu self.NEW_INPUT))
    (setv jMenuItemKey (JMenuItem self.NEW_KEY_INPUT))
    (setv jMenuItemMouse (JMenuItem self.NEW_MOUSE_INPUT))
    (setv jMenuItemJoystick (JMenuItem self.NEW_JOYSTICK_INPUT))
    (jMenuItemKey.addActionListener self)
    (jMenuItemMouse.addActionListener self)
    (jMenuItemJoystick.addActionListener self)
    (jMenu.add jMenuItemKey)
    (jMenu.add jMenuItemMouse)
    (jMenu.add jMenuItemJoystick)
    (return jMenu))
  (defn getOutputJPopupMenu [self]
    (setv jMenu (JMenu self.NEW_OUTPUT))
    (setv jMenuItemImage (JMenuItem self.NEW_IMAGE_OUTPUT))
    (jMenuItemImage.addActionListener self)
    (jMenu.add jMenuItemImage)
    (return jMenu))
  (defn addProcessor [self #^ ProfileActionScriptProcessorInterface profileActionProcessorInterface]
    (import org.allbinary.input.automation.actions.script.condition.processors.ProfileActionScriptProcessorInterface [ProfileActionScriptProcessorInterface])
    (self.logUtil.putF self.commonStrings.START self "addInput")
    (. (self.getProfileActionProcessorInterfaceVector) (add profileActionProcessorInterface))
    (self.add profileActionProcessorInterface)
    None)
  (defn removeProcessor [self #^ ProfileActionScriptProcessorInterface profileActionProcessorInterface]
    (import org.allbinary.input.automation.actions.script.condition.processors.ProfileActionScriptProcessorInterface [ProfileActionScriptProcessorInterface])
    (self.logUtil.putF self.commonStrings.START self "removeInput")
    (. (self.getProfileActionProcessorInterfaceVector) (remove profileActionProcessorInterface))
    (self.remove profileActionProcessorInterface)
    None)
  (defn removeCondition [self #^ ProfileActionScriptNodeInterface profileActionScriptNodeInterface]
    (import org.allbinary.input.automation.actions.script.ProfileActionScriptNodeInterface [ProfileActionScriptNodeInterface])
    (self.logUtil.putF self.commonStrings.START self "removeCondition")
    (. (self.getProfileActionConditionInterfaceVector) (remove profileActionScriptNodeInterface))
    (self.remove profileActionScriptNodeInterface)
    None)
  (defn addCondition [self #^ ProfileActionScriptNodeInterface profileActionScriptNodeInterface]
    (import org.allbinary.input.automation.actions.script.ProfileActionScriptNodeInterface [ProfileActionScriptNodeInterface])
    (self.logUtil.putF self.commonStrings.START self "addCondition")
    (. (self.getProfileActionConditionInterfaceVector) (add profileActionScriptNodeInterface))
    (self.add profileActionScriptNodeInterface)
    None)
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.input.automation.actions.script.condition.GenericProfileActionScriptConditionData [GenericProfileActionScriptConditionData])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.input.automation.actions.script.condition.processors.ProfileActionScriptProcessorInterface [ProfileActionScriptProcessorInterface])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (document.createElement GenericProfileActionScriptConditionData.NAME))
    (setv profileActionConditionInterfaceVector (self.getProfileActionConditionInterfaceVector))
    (setv size (profileActionConditionInterfaceVector.size))
    (for [index (range 0 size)]
      (setv profileActionConditionInterface (profileActionConditionInterfaceVector.get index))
      (node.appendChild (profileActionConditionInterface.toXmlNode document)))
    (setv profileActionProcessorInterfaceVector (self.getProfileActionProcessorInterfaceVector))
    (setv size2 (profileActionProcessorInterfaceVector.size))
    (for [index (range 0 size2)]
      (setv profileActionProcessorInterface (profileActionProcessorInterfaceVector.get index))
      (node.appendChild (profileActionProcessorInterface.toXmlNode document)))
    (return node))
  (defn getProfileActionConditionInterfaceVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.profileActionConditionInterfaceVector))
  (defn setProfileActionConditionInterfaceVector [self #^ BasicArrayList profileActionConditionInterfaceVector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv self.profileActionConditionInterfaceVector profileActionConditionInterfaceVector)
    None)
  (defn actionPerformed [self #^ ActionEvent actionEvent]
    (import org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptCondition [TimeIntervalActionScriptCondition])
    (import org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptCondition [AlwaysActionScriptCondition])
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition [ColorAtActionScriptCondition])
    (import org.allbinary.input.automation.actions.script.JTreeInterfaceFactory [JTreeInterfaceFactory])
    (import org.allbinary.input.automation.actions.script.ProfileActionScriptNodeInterface [ProfileActionScriptNodeInterface])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInput [KeyboardActionScriptInput])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInput [MouseActionScriptInput])
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutput [ImageActionScriptOutput])
    (try
      (java_super_call (super) "actionPerformed" actionEvent)
      (cond
        (= (java_compare_to (actionEvent.getActionCommand) self.DELETE) 0)
          (when (isinstance (self.getParent) ProfileActionScriptNodeInterface)
            (setv profileActionScriptNodeInterface (self.getParent))
            (profileActionScriptNodeInterface.removeCondition self)
            (. (JTreeInterfaceFactory.getInstance) (getJTreeInterface) (updateJTree)))
        (= (java_compare_to (actionEvent.getActionCommand) self.NEW_COLOR_AT) 0)
          (do
            (self.addCondition (ColorAtActionScriptCondition))
            (self.updateTree))
        (= (java_compare_to (actionEvent.getActionCommand) self.NEW_ALWAYS) 0)
          (do
            (self.addCondition (AlwaysActionScriptCondition))
            (self.updateTree))
        (= (java_compare_to (actionEvent.getActionCommand) self.NEW_TIME_INTERVAL) 0)
          (do
            (self.addCondition (TimeIntervalActionScriptCondition))
            (self.updateTree))
        (= (java_compare_to (actionEvent.getActionCommand) self.NEW_KEY_INPUT) 0)
          (do
            (self.addProcessor (KeyboardActionScriptInput))
            (self.updateTree))
        (= (java_compare_to (actionEvent.getActionCommand) self.NEW_MOUSE_INPUT) 0)
          (do
            (self.addProcessor (MouseActionScriptInput))
            (self.updateTree))
        (= (java_compare_to (actionEvent.getActionCommand) self.NEW_IMAGE_OUTPUT) 0)
          (do
            (self.addProcessor (ImageActionScriptOutput))
            (self.updateTree)))
      (except [e Exception]
        (self.logUtil.put "Error" self "actionPerformed" e)))
    None)
  (defn getProfileActionProcessorInterfaceVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.profileActionProcessorInterfaceVector))
  (defn setProfileActionProcessorInterfaceVector [self #^ BasicArrayList profileActionProcessorInterfaceVector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv self.profileActionProcessorInterfaceVector profileActionProcessorInterfaceVector)
    None)
  (defn updateTree [self]
    (import org.allbinary.input.automation.actions.script.JTreeInterfaceFactory [JTreeInterfaceFactory])
    (. (JTreeInterfaceFactory.getInstance) (getJTreeInterface) (updateJTree))
    (setv treePath (TreePath self))
    (. (JTreeInterfaceFactory.getInstance) (getJTreeInterface) (getActionScriptJTree) (expandPath treePath))
    None)
  (defn shouldProcess [self #^ int frame]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv profileActionConditionInterfaceVector (self.getProfileActionConditionInterfaceVector))
    (setv size (profileActionConditionInterfaceVector.size))
    (for [index (range 0 size)]
      (setv profileActionScriptConditionInterface (profileActionConditionInterfaceVector.get index))
      (when (not (profileActionScriptConditionInterface.shouldProcess frame))
        (return False)))
    (return True))
  (defn process [self #^ int frame]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.input.automation.actions.script.condition.processors.ProfileActionScriptProcessorInterface [ProfileActionScriptProcessorInterface])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append "Start - Processing ") (appendint (. (self.getProfileActionProcessorInterfaceVector) (size))) (append " inputs"))) self self.commonStrings.PROCESS)
    (setv profileActionProcessorInterfaceVector (self.getProfileActionProcessorInterfaceVector))
    (setv size (profileActionProcessorInterfaceVector.size))
    (for [index (range 0 size)]
      (setv profileActionScriptProcessorInterface (profileActionProcessorInterfaceVector.get index))
      (profileActionScriptProcessorInterface.process frame))
    None))

; from java.awt.event.ActionEvent import ActionEvent
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.swing.JMenu import JMenu
; from javax.swing.JMenuItem import JMenuItem
; from javax.swing.tree.TreePath import TreePath
; from org.allbinary.input.automation.actions.script.JTreeInterfaceFactory import JTreeInterfaceFactory
; from org.allbinary.input.automation.actions.script.ProfileActionScriptNodeInterface import ProfileActionScriptNodeInterface
; from org.allbinary.input.automation.actions.script.condition.processors.ProfileActionScriptProcessorInterface import ProfileActionScriptProcessorInterface
; from org.allbinary.input.automation.actions.script.condition.processors.input.GenericProfileActionScriptInputData import GenericProfileActionScriptInputData
; from org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInput import KeyboardActionScriptInput
; from org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInput import MouseActionScriptInput
; from org.allbinary.input.automation.actions.script.condition.processors.input.ProfileActionScriptInputFactory import ProfileActionScriptInputFactory
; from org.allbinary.input.automation.module.actions.script.condition.processors.output.GenericProfileActionScriptOutputData import GenericProfileActionScriptOutputData
; from org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutput import ImageActionScriptOutput
; from org.allbinary.input.automation.module.actions.script.condition.processors.output.ProfileActionScriptOutputFactory import ProfileActionScriptOutputFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList

