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
; package org.allbinary.input.automation.actions.script
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_bases])
; from java.awt.event.ActionListener import ActionListener
; from javax.swing.tree.DefaultMutableTreeNode import DefaultMutableTreeNode
(import org.allbinary.input.automation.actions.script.ProfileActionScriptItemInterface [ProfileActionScriptItemInterface])
(defclass [java_inherited_overloads] ProfileActionScriptItem [#* (java_bases DefaultMutableTreeNode ProfileActionScriptItemInterface ActionListener)]
  (setv #^ str EDIT "Edit")
  (setv #^ str DELETE "Delete")
  (setv #^ str NEW_CONDITION "New Condition")
  (setv #^ str NEW_INPUT "New Input")
  (setv #^ str NEW_OUTPUT "New Output")
  (setv #^ str NEW_COLOR_AT "Color At")
  (setv #^ str NEW_TIME_INTERVAL "Time Interval")
  (setv #^ str NEW_ALWAYS "Always On/Off")
  (setv #^ str NEW_KEY_INPUT "Key")
  (setv #^ str NEW_MOUSE_INPUT "Mouse")
  (setv #^ str NEW_JOYSTICK_INPUT "Joystick")
  (setv #^ str NEW_IMAGE_OUTPUT "Image")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "jPopupMenu" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "jPopupMenu" (vars self))
      (setv self.jPopupMenu None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 2)
        (__class__._constructor2 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor2 [self label node]
    (__class__._java_defaults self)
    (import org.w3c.dom.Node [Node])
    (. (super) (__init__ label))
    (__class__._init_fields self)
    (self.init)
    (self.logUtil.putF (+ "Label: " label) self self.commonStrings.CONSTRUCTOR)
    None)
  (defn _constructor1 [self label]
    (__class__._java_defaults self)
    (. (super) (__init__ label))
    (__class__._init_fields self)
    (self.init)
    (self.logUtil.putF (+ "Label: " label) self self.commonStrings.CONSTRUCTOR)
    None)
  (defn init [self]
    (self.setJPopupMenu (JPopupMenu))
    (setv jMenuItemEdit (JMenuItem ProfileActionScriptItem.EDIT))
    (setv jMenuItemDelete (JMenuItem ProfileActionScriptItem.DELETE))
    (jMenuItemEdit.addActionListener self)
    (jMenuItemDelete.addActionListener self)
    (. (self.getJPopupMenu) (add jMenuItemEdit))
    (. (self.getJPopupMenu) (add jMenuItemDelete))
    None)
  (defn process [self frame]
    (raise (RuntimeError)))
  (defn getJPopupMenu [self]
    (return self.jPopupMenu))
  (defn showDialog [self]
    (raise (RuntimeError)))
  (defn actionPerformed [self actionEvent]
    (when (= (. (actionEvent.getActionCommand) (compareTo ProfileActionScriptItem.EDIT)) 0)
      (self.showDialog))
    None)
  (defn setJPopupMenu [self jPopupMenu]
    (setv self.jPopupMenu jPopupMenu)
    None))

; from java.awt.event.ActionEvent import ActionEvent
; from javax.swing.JPopupMenu import JPopupMenu
; from javax.swing.JMenuItem import JMenuItem
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Node import Node

