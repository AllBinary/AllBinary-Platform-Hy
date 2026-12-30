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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
; from javax.swing.JPanel import JPanel
(defclass [java_inherited_overloads] TimeIntervalActionScriptConditionJPanel [JPanel]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "timeIntervalActionScriptConditionInterface" None))
    (. (vars self) (setdefault "jLabel1" None))
    (. (vars self) (setdefault "jLabel2" None))
    (. (vars self) (setdefault "okJButton" None))
    (. (vars self) (setdefault "timeIntervalActionJButton" None))
    (. (vars self) (setdefault "timeIntervalActionJDialog" None))
    (. (vars self) (setdefault "timeIntervalJTextField" None))
    (. (vars self) (setdefault "titleJLabel" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "timeIntervalActionScriptConditionInterface" (vars self))
      (setv self.timeIntervalActionScriptConditionInterface None))
    (when (not-in "jLabel1" (vars self))
      (setv self.jLabel1 None))
    (when (not-in "jLabel2" (vars self))
      (setv self.jLabel2 None))
    (when (not-in "okJButton" (vars self))
      (setv self.okJButton None))
    (when (not-in "timeIntervalActionJButton" (vars self))
      (setv self.timeIntervalActionJButton None))
    (when (not-in "timeIntervalActionJDialog" (vars self))
      (setv self.timeIntervalActionJDialog None))
    (when (not-in "timeIntervalJTextField" (vars self))
      (setv self.timeIntervalJTextField None))
    (when (not-in "titleJLabel" (vars self))
      (setv self.titleJLabel None))
    None)
  (defn __init__ [self #^ TimeIntervalActionScriptConditionInterface timeIntervalActionScriptConditionInterface]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (self.initComponents)
    (setv self.timeIntervalActionScriptConditionInterface timeIntervalActionScriptConditionInterface)
    (self.set)
    None)
  (defn set [self]
    (. (self.getTimeIntervalJTextField) (setText (java_str (. (self.timeIntervalActionScriptConditionInterface.getTimeDelayHelper) delay))))
    (self.timeIntervalActionScriptConditionInterface.log)
    None)
  (defn update [self]
    (setattr (setx _jt0 (self.timeIntervalActionScriptConditionInterface.getTimeDelayHelper)) "delay" (int (. (self.getTimeIntervalJTextField) (getText))))
    (self.timeIntervalActionScriptConditionInterface.log)
    None)
  (defn getTimeIntervalJTextField [self]
    (return self.timeIntervalJTextField))
  (defn setTimeIntervalJTextField [self #^ JTextField timeIntervalJTextField]
    (setv self.timeIntervalJTextField timeIntervalJTextField)
    None)
  (defn getTimeIntervalActionJDialog [self]
    (return self.timeIntervalActionJDialog))
  (defn setTimeIntervalActionJDialog [self #^ JDialog timeIntervalActionJDialog]
    (setv self.timeIntervalActionJDialog timeIntervalActionJDialog)
    None)
  (defn initComponents [self]
    (setv self.timeIntervalActionJDialog (JDialog))
    (setv self.titleJLabel (JLabel))
    (setv self.okJButton (JButton))
    (setv self.jLabel2 (JLabel))
    (setv self.timeIntervalJTextField (JTextField))
    (setv self.timeIntervalActionJButton (JButton))
    (setv self.jLabel1 (JLabel))
    (self.timeIntervalActionJDialog.setMinimumSize (Dimension 250 150))
    (self.titleJLabel.setText "Time Interval Condition Options")
    (self.okJButton.setText "OK")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN67026 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "okJButtonActionPerformed") self _java_listener_owner) (okJButtonActionPerformed evt))
        None))
    (self.okJButton.addActionListener (_JavaListenerN67026))
    (self.jLabel2.setText "Time (ms):")
    (setv timeIntervalActionJDialogLayout (GroupLayout (self.timeIntervalActionJDialog.getContentPane)))
    (. (self.timeIntervalActionJDialog.getContentPane) (setLayout timeIntervalActionJDialogLayout))
    (timeIntervalActionJDialogLayout.setHorizontalGroup (. (timeIntervalActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (timeIntervalActionJDialogLayout.createSequentialGroup) (addGroup (. (timeIntervalActionJDialogLayout.createParallelGroup GroupLayout.Alignment.TRAILING) (addGroup GroupLayout.Alignment.LEADING (. (timeIntervalActionJDialogLayout.createSequentialGroup) (addGap 82 82 82) (addComponent self.okJButton))) (addGroup GroupLayout.Alignment.LEADING (. (timeIntervalActionJDialogLayout.createSequentialGroup) (addGap 32 32 32) (addGroup (. (timeIntervalActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (timeIntervalActionJDialogLayout.createSequentialGroup) (addComponent self.jLabel2) (addGap 16 16 16) (addComponent self.timeIntervalJTextField GroupLayout.DEFAULT_SIZE 85 32767))) (addComponent self.titleJLabel))))))) (addContainerGap 36 32767)))))
    (timeIntervalActionJDialogLayout.setVerticalGroup (. (timeIntervalActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (timeIntervalActionJDialogLayout.createSequentialGroup) (addContainerGap) (addComponent self.titleJLabel) (addGap 20 20 20) (addGroup (. (timeIntervalActionJDialogLayout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.jLabel2) (addComponent self.timeIntervalJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))) (addGap 15 15 15) (addComponent self.okJButton) (addContainerGap)))))
    (self.setMinimumSize (Dimension 100 0))
    (self.timeIntervalActionJButton.setText "Edit")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN68211 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "timeIntervalActionJButtonActionPerformed") self _java_listener_owner) (timeIntervalActionJButtonActionPerformed evt))
        None))
    (self.timeIntervalActionJButton.addActionListener (_JavaListenerN68211))
    (self.jLabel1.setText "Time Interval:")
    (setv layout (GroupLayout self))
    (self.setLayout layout)
    (layout.setHorizontalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createSequentialGroup) (addComponent self.jLabel1) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED GroupLayout.DEFAULT_SIZE 32767) (addComponent self.timeIntervalActionJButton)))))
    (layout.setVerticalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.jLabel1) (addComponent self.timeIntervalActionJButton)))))
    None)
  (defn okJButtonActionPerformed [self #^ ActionEvent evt]
    (self.update)
    (. (self.getTimeIntervalActionJDialog) (setVisible False))
    None)
  (defn timeIntervalActionJButtonActionPerformed [self #^ ActionEvent evt]
    (. (self.getTimeIntervalActionJDialog) (setVisible True))
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from java.awt.Dimension import Dimension
; from java.awt.event.ActionEvent import ActionEvent
; from java.awt.event.ActionListener import ActionListener
; from javax.swing.GroupLayout import GroupLayout
; from javax.swing.JButton import JButton
; from javax.swing.JDialog import JDialog
; from javax.swing.JLabel import JLabel
; from javax.swing.JTextField import JTextField
; from javax.swing.LayoutStyle import LayoutStyle

