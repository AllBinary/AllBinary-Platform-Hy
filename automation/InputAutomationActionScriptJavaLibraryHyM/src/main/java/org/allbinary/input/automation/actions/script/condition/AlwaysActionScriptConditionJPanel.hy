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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; from javax.swing.JPanel import JPanel
(defclass [java_inherited_overloads] AlwaysActionScriptConditionJPanel [JPanel]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "alwaysActionScriptConditionInterface" None))
    (. (vars self) (setdefault "alwaysActionJButton" None))
    (. (vars self) (setdefault "alwaysActionJDialog" None))
    (. (vars self) (setdefault "alwaysJComboBox" None))
    (. (vars self) (setdefault "jLabel1" None))
    (. (vars self) (setdefault "jLabel2" None))
    (. (vars self) (setdefault "okJButton" None))
    (. (vars self) (setdefault "titleJLabel" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "alwaysActionScriptConditionInterface" (vars self))
      (setv self.alwaysActionScriptConditionInterface None))
    (when (not-in "alwaysActionJButton" (vars self))
      (setv self.alwaysActionJButton None))
    (when (not-in "alwaysActionJDialog" (vars self))
      (setv self.alwaysActionJDialog None))
    (when (not-in "alwaysJComboBox" (vars self))
      (setv self.alwaysJComboBox None))
    (when (not-in "jLabel1" (vars self))
      (setv self.jLabel1 None))
    (when (not-in "jLabel2" (vars self))
      (setv self.jLabel2 None))
    (when (not-in "okJButton" (vars self))
      (setv self.okJButton None))
    (when (not-in "titleJLabel" (vars self))
      (setv self.titleJLabel None))
    None)
  (defn __init__ [self #^ AlwaysActionScriptConditionInterface alwaysActionScriptConditionInterface]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (self.initComponents)
    (setv self.alwaysActionScriptConditionInterface alwaysActionScriptConditionInterface)
    (self.set)
    None)
  (defn set [self]
    (if (java_predicate self.alwaysActionScriptConditionInterface "isIsOn")
      (self.alwaysJComboBox.setSelectedIndex 0)
      (self.alwaysJComboBox.setSelectedIndex 1))
    (self.alwaysActionScriptConditionInterface.log)
    None)
  (defn update [self]
    (if (= (self.alwaysJComboBox.getSelectedIndex) 0)
      (self.alwaysActionScriptConditionInterface.setIsOn True)
      (self.alwaysActionScriptConditionInterface.setIsOn False))
    (self.alwaysActionScriptConditionInterface.log)
    None)
  (defn getAlwaysActionJDialog [self]
    (return self.alwaysActionJDialog))
  (defn setAlwaysActionJDialog [self #^ JDialog alwaysActionJDialog]
    (setv self.alwaysActionJDialog alwaysActionJDialog)
    None)
  (defn initComponents [self]
    (setv self.alwaysActionJDialog (JDialog))
    (setv self.titleJLabel (JLabel))
    (setv self.okJButton (JButton))
    (setv self.jLabel2 (JLabel))
    (setv self.alwaysJComboBox (JComboBox))
    (setv self.alwaysActionJButton (JButton))
    (setv self.jLabel1 (JLabel))
    (self.alwaysActionJDialog.setMinimumSize (Dimension 250 150))
    (self.titleJLabel.setText "Always Condition Options")
    (self.okJButton.setText "OK")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN66985 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "okJButtonActionPerformed") self _java_listener_owner) (okJButtonActionPerformed evt))
        None))
    (self.okJButton.addActionListener (_JavaListenerN66985))
    (self.jLabel2.setText "On:")
    (self.alwaysJComboBox.setModel (DefaultComboBoxModel ["true" "false"]))
    (setv alwaysActionJDialogLayout (GroupLayout (self.alwaysActionJDialog.getContentPane)))
    (. (self.alwaysActionJDialog.getContentPane) (setLayout alwaysActionJDialogLayout))
    (alwaysActionJDialogLayout.setHorizontalGroup (. (alwaysActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (alwaysActionJDialogLayout.createSequentialGroup) (addGroup (. (alwaysActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (alwaysActionJDialogLayout.createSequentialGroup) (addGap 47 47 47) (addGroup (. (alwaysActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING False) (addGroup GroupLayout.Alignment.TRAILING (. (alwaysActionJDialogLayout.createSequentialGroup) (addComponent self.jLabel2) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED GroupLayout.DEFAULT_SIZE 32767) (addComponent self.alwaysJComboBox GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))) (addComponent self.titleJLabel))))) (addGroup (. (alwaysActionJDialogLayout.createSequentialGroup) (addGap 79 79 79) (addComponent self.okJButton))))) (addContainerGap 45 32767)))))
    (alwaysActionJDialogLayout.setVerticalGroup (. (alwaysActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (alwaysActionJDialogLayout.createSequentialGroup) (addContainerGap) (addComponent self.titleJLabel) (addGap 20 20 20) (addGroup (. (alwaysActionJDialogLayout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.alwaysJComboBox GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) (addComponent self.jLabel2))) (addGap 15 15 15) (addComponent self.okJButton) (addContainerGap)))))
    (self.setMinimumSize (Dimension 100 0))
    (self.alwaysActionJButton.setText "Edit")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN68280 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "alwaysActionJButtonActionPerformed") self _java_listener_owner) (alwaysActionJButtonActionPerformed evt))
        None))
    (self.alwaysActionJButton.addActionListener (_JavaListenerN68280))
    (self.jLabel1.setText "Always:")
    (setv layout (GroupLayout self))
    (self.setLayout layout)
    (layout.setHorizontalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createSequentialGroup) (addComponent self.jLabel1) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED 33 32767) (addComponent self.alwaysActionJButton)))))
    (layout.setVerticalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.jLabel1) (addComponent self.alwaysActionJButton)))))
    None)
  (defn okJButtonActionPerformed [self #^ ActionEvent evt]
    (self.update)
    (. (self.getAlwaysActionJDialog) (setVisible False))
    None)
  (defn alwaysActionJButtonActionPerformed [self #^ ActionEvent evt]
    (. (self.getAlwaysActionJDialog) (setVisible True))
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from java.awt.Dimension import Dimension
; from java.awt.event.ActionEvent import ActionEvent
; from java.awt.event.ActionListener import ActionListener
; from javax.swing.DefaultComboBoxModel import DefaultComboBoxModel
; from javax.swing.GroupLayout import GroupLayout
; from javax.swing.JButton import JButton
; from javax.swing.JComboBox import JComboBox
; from javax.swing.JDialog import JDialog
; from javax.swing.JLabel import JLabel
; from javax.swing.LayoutStyle import LayoutStyle

