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
; from java.awt.Panel import Panel
(defclass [java_inherited_overloads] RemoveActionScriptItemJPanel [Panel]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "genericProfileActionJPanel" None))
    (. (vars self) (setdefault "profileActionScriptConditionInterface" None))
    (. (vars self) (setdefault "removeJButton" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "genericProfileActionJPanel" (vars self))
      (setv self.genericProfileActionJPanel None))
    (when (not-in "profileActionScriptConditionInterface" (vars self))
      (setv self.profileActionScriptConditionInterface None))
    (when (not-in "removeJButton" (vars self))
      (setv self.removeJButton None))
    None)
  (defn __init__ [self #^ GenericProfileActionJPanel genericProfileActionJPanel #^ ProfileActionScriptConditionInterface profileActionScriptConditionInterface]
    (__class__._java_defaults self)
    (import org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface [ProfileActionScriptConditionInterface])
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel [GenericProfileActionJPanel])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.initComponents)
    (setv self.genericProfileActionJPanel genericProfileActionJPanel)
    (setv self.profileActionScriptConditionInterface profileActionScriptConditionInterface)
    None)
  (defn initComponents [self]
    (setv self.removeJButton (JButton))
    (self.setLayout (GridLayout))
    (self.removeJButton.setText "Remove")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN66292 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "removeJButtonActionPerformed") self _java_listener_owner) (removeJButtonActionPerformed evt))
        None))
    (self.removeJButton.addActionListener (_JavaListenerN66292))
    (self.add self.removeJButton)
    None)
  (defn removeJButtonActionPerformed [self #^ ActionEvent evt]
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction [GenericProfileAction])
    (setv genericProfileAction (self.genericProfileActionJPanel.getGenericProfileAction))
    (when (is genericProfileAction None)
      (self.logUtil.putF "GenericProfileAction was null" self "removeJButtonActionPerformed")
      (return))
    (. (genericProfileAction.getGenericProfileActionScript) (removeCondition self.profileActionScriptConditionInterface))
    (self.genericProfileActionJPanel.updateProfileActionUI)
    None))

; from org.allbinary.input.automation.actions.script.condition.ProfileActionScriptConditionInterface import ProfileActionScriptConditionInterface
; from org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction import GenericProfileAction
; from org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel import GenericProfileActionJPanel
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from java.awt.GridLayout import GridLayout
; from java.awt.event.ActionEvent import ActionEvent
; from java.awt.event.ActionListener import ActionListener
; from javax.swing.JButton import JButton

