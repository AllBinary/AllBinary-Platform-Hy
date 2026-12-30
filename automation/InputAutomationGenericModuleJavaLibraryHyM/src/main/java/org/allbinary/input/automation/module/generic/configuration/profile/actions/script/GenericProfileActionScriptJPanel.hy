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
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.input.automation.actions.script.JTreeInterface [JTreeInterface])
; from javax.swing.JPanel import JPanel
(defclass [java_inherited_overloads] GenericProfileActionScriptJPanel [#* (java_bases JPanel JTreeInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "defaultMutableTreeNode" None))
    (. (vars self) (setdefault "genericProfileActionScript" None))
    (. (vars self) (setdefault "actionScriptJTree" None))
    (. (vars self) (setdefault "jScrollPane1" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.defaultMutableTreeNode (DefaultMutableTreeNode "Root"))
    (when (not-in "genericProfileActionScript" (vars self))
      (setv self.genericProfileActionScript None))
    (when (not-in "actionScriptJTree" (vars self))
      (setv self.actionScriptJTree None))
    (when (not-in "jScrollPane1" (vars self))
      (setv self.jScrollPane1 None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (self.initComponents)
    None)
  (defn updateJTree [self]
    (setv defaultTreeModel (DefaultTreeModel (self.getGenericProfileActionScript)))
    (. (self.getActionScriptJTree) (setModel defaultTreeModel))
    (self.repaint)
    (self.logUtil.putF "Updated UI" self "updateJTree")
    None)
  (defn getGenericProfileActionScript [self]
    (return self.genericProfileActionScript))
  (defn setGenericProfileActionScript [self #^ GenericProfileActionScript genericProfileActionScript]
    (setv self.genericProfileActionScript genericProfileActionScript)
    None)
  (defn getActionScriptJTree [self]
    (return self.actionScriptJTree))
  (defn setActionScriptJTree [self #^ JTree actionScriptJTree]
    (setv self.actionScriptJTree actionScriptJTree)
    None)
  (defn initComponents [self]
    (setv self.jScrollPane1 (JScrollPane))
    (setv self.actionScriptJTree (JTree))
    (self.setLayout (GridLayout 1 0))
    (self.actionScriptJTree.setPreferredSize (Dimension 500 500))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN66909 [MouseAdapter]
      (defn mouseClicked [self #^ MouseEvent evt]
        (. (if (hasattr self "actionScriptJTreeMouseClicked") self _java_listener_owner) (actionScriptJTreeMouseClicked evt))
        None)
      (defn mouseReleased [self #^ MouseEvent evt]
        (. (if (hasattr self "actionScriptJTreeMouseReleased") self _java_listener_owner) (actionScriptJTreeMouseReleased evt))
        None))
    (self.actionScriptJTree.addMouseListener (_JavaListenerN66909))
    (self.jScrollPane1.setViewportView self.actionScriptJTree)
    (self.add self.jScrollPane1)
    None)
  (defn actionScriptJTreeMouseReleased [self #^ MouseEvent evt]
    (import org.allbinary.input.automation.actions.script.condition.CustomTreeNodeInterface [CustomTreeNodeInterface])
    (setv button (evt.getButton))
    (when (= button MouseEvent.BUTTON3)
      (setv treePath (. (self.getActionScriptJTree) (getSelectionPath)))
      (when (is-not treePath None)
        (setv anyType (treePath.getLastPathComponent))
        (when (isinstance anyType CustomTreeNodeInterface)
          (setv customTreeNodeInterface anyType)
          (setv jPopupMenu (customTreeNodeInterface.getJPopupMenu))
          (jPopupMenu.show (evt.getSource) (evt.getX) (evt.getY)))))
    None)
  (defn actionScriptJTreeMouseClicked [self #^ MouseEvent evt]
    None))

; from java.awt.event.MouseEvent import MouseEvent
; from javax.swing.JPopupMenu import JPopupMenu
; from javax.swing.JComponent import JComponent
; from javax.swing.tree.DefaultMutableTreeNode import DefaultMutableTreeNode
; from javax.swing.tree.DefaultTreeModel import DefaultTreeModel
; from javax.swing.tree.TreePath import TreePath
; from org.allbinary.input.automation.actions.script.condition.CustomTreeNodeInterface import CustomTreeNodeInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from java.awt.Dimension import Dimension
; from java.awt.GridLayout import GridLayout
; from java.awt.event.MouseAdapter import MouseAdapter
; from javax.swing.JScrollPane import JScrollPane
; from javax.swing.JTree import JTree

