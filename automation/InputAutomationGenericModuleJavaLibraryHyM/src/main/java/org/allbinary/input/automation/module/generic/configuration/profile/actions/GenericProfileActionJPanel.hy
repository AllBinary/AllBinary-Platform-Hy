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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; from javax.swing.JPanel import JPanel
(defclass [java_inherited_overloads] GenericProfileActionJPanel [JPanel]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "genericProfileAction" None))
    (. (vars self) (setdefault "genericProfileActionScriptJPanel" None))
    (. (vars self) (setdefault "blankProfileActionScriptJPanel" None))
    (. (vars self) (setdefault "genericProfileActionScriptJScrollPane" None))
    (. (vars self) (setdefault "ifJLabel" None))
    (. (vars self) (setdefault "newAlwaysJButton" None))
    (. (vars self) (setdefault "newColorAtJButton" None))
    (. (vars self) (setdefault "newTimeIntervalJButton" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "genericProfileAction" (vars self))
      (setv self.genericProfileAction None))
    (when (not-in "genericProfileActionScriptJPanel" (vars self))
      (setv self.genericProfileActionScriptJPanel None))
    (when (not-in "blankProfileActionScriptJPanel" (vars self))
      (setv self.blankProfileActionScriptJPanel None))
    (when (not-in "genericProfileActionScriptJScrollPane" (vars self))
      (setv self.genericProfileActionScriptJScrollPane None))
    (when (not-in "ifJLabel" (vars self))
      (setv self.ifJLabel None))
    (when (not-in "newAlwaysJButton" (vars self))
      (setv self.newAlwaysJButton None))
    (when (not-in "newColorAtJButton" (vars self))
      (setv self.newColorAtJButton None))
    (when (not-in "newTimeIntervalJButton" (vars self))
      (setv self.newTimeIntervalJButton None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.initComponents)
    None)
  (defn updateProfileActionUI [self]
    (import org.allbinary.input.automation.actions.script.JTreeInterfaceFactory [JTreeInterfaceFactory])
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel [GenericProfileActionScriptJPanel])
    (self.blankProfileActionScriptJPanel.removeAll)
    (setv genericProfileActionScriptJPanel (GenericProfileActionScriptJPanel))
    (. (JTreeInterfaceFactory.getInstance) (set genericProfileActionScriptJPanel))
    (self.setGenericProfileActionScriptJPanel genericProfileActionScriptJPanel)
    (. (self.getGenericProfileActionScriptJPanel) (setGenericProfileActionScript (. (self.getGenericProfileAction) (getGenericProfileActionScript))))
    (. (self.getGenericProfileActionScriptJPanel) (updateJTree))
    (setv layout (self.blankProfileActionScriptJPanel.getLayout))
    (layout.setHorizontalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGap 0 395 32767) (addComponent (self.getGenericProfileActionScriptJPanel) GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)))
    (layout.setVerticalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGap 0 256 32767) (addComponent (self.getGenericProfileActionScriptJPanel) GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)))
    (self.logUtil.putF "Updated UI" self "updateUI")
    None)
  (defn getGenericProfileAction [self]
    (return self.genericProfileAction))
  (defn setGenericProfileAction [self #^ GenericProfileAction genericProfileAction]
    (setv self.genericProfileAction genericProfileAction)
    None)
  (defn getGenericProfileActionScriptJPanel [self]
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel [GenericProfileActionScriptJPanel])
    (return self.genericProfileActionScriptJPanel))
  (defn setGenericProfileActionScriptJPanel [self #^ GenericProfileActionScriptJPanel genericProfileActionScriptJPanel]
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel [GenericProfileActionScriptJPanel])
    (setv self.genericProfileActionScriptJPanel genericProfileActionScriptJPanel)
    None)
  (defn initComponents [self]
    (setv self.genericProfileActionScriptJScrollPane (JScrollPane))
    (setv self.blankProfileActionScriptJPanel (JPanel))
    (setv self.ifJLabel (JLabel))
    (setv self.newColorAtJButton (JButton))
    (setv self.newTimeIntervalJButton (JButton))
    (setv self.newAlwaysJButton (JButton))
    (self.setMinimumSize (Dimension 440 275))
    (self.setPreferredSize (Dimension 440 275))
    (self.genericProfileActionScriptJScrollPane.setPreferredSize (Dimension 474 270))
    (self.blankProfileActionScriptJPanel.setMinimumSize (Dimension 400 200))
    (setv blankProfileActionScriptJPanelLayout (GroupLayout self.blankProfileActionScriptJPanel))
    (self.blankProfileActionScriptJPanel.setLayout blankProfileActionScriptJPanelLayout)
    (blankProfileActionScriptJPanelLayout.setHorizontalGroup (. (blankProfileActionScriptJPanelLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGap 0 9996 32767)))
    (blankProfileActionScriptJPanelLayout.setVerticalGroup (. (blankProfileActionScriptJPanelLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGap 0 9967 32767)))
    (self.genericProfileActionScriptJScrollPane.setViewportView self.blankProfileActionScriptJPanel)
    (self.ifJLabel.setText "Conditions:")
    (self.newColorAtJButton.setText "Color Range At")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN67962 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "newColorAtJButtonActionPerformed") self _java_listener_owner) (newColorAtJButtonActionPerformed evt))
        None))
    (self.newColorAtJButton.addActionListener (_JavaListenerN67962))
    (self.newTimeIntervalJButton.setText "Time Interval")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN68101 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "newTimeIntervalJButtonActionPerformed") self _java_listener_owner) (newTimeIntervalJButtonActionPerformed evt))
        None))
    (self.newTimeIntervalJButton.addActionListener (_JavaListenerN68101))
    (self.newAlwaysJButton.setText "Always On/Off")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN68240 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "newAlwaysJButtonActionPerformed") self _java_listener_owner) (newAlwaysJButtonActionPerformed evt))
        None))
    (self.newAlwaysJButton.addActionListener (_JavaListenerN68240))
    (setv layout (GroupLayout self))
    (self.setLayout layout)
    (layout.setHorizontalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createSequentialGroup) (addComponent self.ifJLabel) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.newColorAtJButton) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.newTimeIntervalJButton) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.newAlwaysJButton) (addContainerGap 61 32767))) (addComponent self.genericProfileActionScriptJScrollPane GroupLayout.DEFAULT_SIZE 440 32767)))
    (layout.setVerticalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createSequentialGroup) (addGroup (. (layout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.ifJLabel GroupLayout.PREFERRED_SIZE 14 GroupLayout.PREFERRED_SIZE) (addComponent self.newColorAtJButton) (addComponent self.newTimeIntervalJButton) (addComponent self.newAlwaysJButton))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.genericProfileActionScriptJScrollPane GroupLayout.DEFAULT_SIZE 246 32767)))))
    None)
  (defn newTimeIntervalJButtonActionPerformed [self #^ ActionEvent evt]
    (import org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface [ProfileActionScriptConditionInterface])
    (import org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptCondition [TimeIntervalActionScriptCondition])
    (self.logUtil.putF "New Time Interval Action Condition" self "newTimeIntervalJButtonActionPerformed")
    (. (self.getGenericProfileAction) (getGenericProfileActionScript) (addCondition (TimeIntervalActionScriptCondition)))
    (self.updateProfileActionUI)
    None)
  (defn newAlwaysJButtonActionPerformed [self #^ ActionEvent evt]
    (import org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptCondition [AlwaysActionScriptCondition])
    (import org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface [ProfileActionScriptConditionInterface])
    (self.logUtil.putF "New EveryTime Action Condition" self "newEveryTimeJButtonActionPerformed")
    (. (self.getGenericProfileAction) (getGenericProfileActionScript) (addCondition (AlwaysActionScriptCondition)))
    (self.updateProfileActionUI)
    None)
  (defn newColorAtJButtonActionPerformed [self #^ ActionEvent evt]
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition [ColorAtActionScriptCondition])
    (import org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface [ProfileActionScriptConditionInterface])
    (self.logUtil.putF "New Color At Action Condition" self "newColorAtJButtonActionPerformed")
    (. (self.getGenericProfileAction) (getGenericProfileActionScript) (addCondition (ColorAtActionScriptCondition)))
    (self.updateProfileActionUI)
    None))

; from org.allbinary.input.automation.actions.script.JTreeInterfaceFactory import JTreeInterfaceFactory
; from org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptCondition import AlwaysActionScriptCondition
; from org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition import ColorAtActionScriptCondition
; from org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface import ProfileActionScriptConditionInterface
; from org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptCondition import TimeIntervalActionScriptCondition
; from org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel import GenericProfileActionScriptJPanel
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from java.awt.Dimension import Dimension
; from java.awt.event.ActionEvent import ActionEvent
; from java.awt.event.ActionListener import ActionListener
; from javax.swing.GroupLayout import GroupLayout
; from javax.swing.JButton import JButton
; from javax.swing.JLabel import JLabel
; from javax.swing.JScrollPane import JScrollPane
; from javax.swing.LayoutStyle import LayoutStyle

