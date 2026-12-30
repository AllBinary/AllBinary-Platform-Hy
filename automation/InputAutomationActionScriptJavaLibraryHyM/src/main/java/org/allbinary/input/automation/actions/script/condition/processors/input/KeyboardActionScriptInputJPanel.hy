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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
; from javax.swing.JPanel import JPanel
(defclass [java_inherited_overloads] KeyboardActionScriptInputJPanel [JPanel]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "keyActionScriptInputInterface" None))
    (. (vars self) (setdefault "addKeyJLabel" None))
    (. (vars self) (setdefault "delayBetweenJLabel" None))
    (. (vars self) (setdefault "delayJTextField" None))
    (. (vars self) (setdefault "holdTimeJLabel" None))
    (. (vars self) (setdefault "inputAutomationTypeJComboBox" None))
    (. (vars self) (setdefault "inputTypeJLabel" None))
    (. (vars self) (setdefault "jLabel1" None))
    (. (vars self) (setdefault "jPanel1" None))
    (. (vars self) (setdefault "keyActionJButton" None))
    (. (vars self) (setdefault "keyActionJDialog" None))
    (. (vars self) (setdefault "keyIntegerJComboBox" None))
    (. (vars self) (setdefault "keyNameJComboBox" None))
    (. (vars self) (setdefault "normalJRadioButton" None))
    (. (vars self) (setdefault "okJButton" None))
    (. (vars self) (setdefault "pressJRadioButton" None))
    (. (vars self) (setdefault "releaseJRadioButton" None))
    (. (vars self) (setdefault "sequenceJRadioButton" None))
    (. (vars self) (setdefault "simultaneousJRadioButton" None))
    (. (vars self) (setdefault "testJLabel" None))
    (. (vars self) (setdefault "textJTextField" None))
    (. (vars self) (setdefault "timeJTextField" None))
    (. (vars self) (setdefault "titleJLabel" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "keyActionScriptInputInterface" (vars self))
      (setv self.keyActionScriptInputInterface None))
    (when (not-in "addKeyJLabel" (vars self))
      (setv self.addKeyJLabel None))
    (when (not-in "delayBetweenJLabel" (vars self))
      (setv self.delayBetweenJLabel None))
    (when (not-in "delayJTextField" (vars self))
      (setv self.delayJTextField None))
    (when (not-in "holdTimeJLabel" (vars self))
      (setv self.holdTimeJLabel None))
    (when (not-in "inputAutomationTypeJComboBox" (vars self))
      (setv self.inputAutomationTypeJComboBox None))
    (when (not-in "inputTypeJLabel" (vars self))
      (setv self.inputTypeJLabel None))
    (when (not-in "jLabel1" (vars self))
      (setv self.jLabel1 None))
    (when (not-in "jPanel1" (vars self))
      (setv self.jPanel1 None))
    (when (not-in "keyActionJButton" (vars self))
      (setv self.keyActionJButton None))
    (when (not-in "keyActionJDialog" (vars self))
      (setv self.keyActionJDialog None))
    (when (not-in "keyIntegerJComboBox" (vars self))
      (setv self.keyIntegerJComboBox None))
    (when (not-in "keyNameJComboBox" (vars self))
      (setv self.keyNameJComboBox None))
    (when (not-in "normalJRadioButton" (vars self))
      (setv self.normalJRadioButton None))
    (when (not-in "okJButton" (vars self))
      (setv self.okJButton None))
    (when (not-in "pressJRadioButton" (vars self))
      (setv self.pressJRadioButton None))
    (when (not-in "releaseJRadioButton" (vars self))
      (setv self.releaseJRadioButton None))
    (when (not-in "sequenceJRadioButton" (vars self))
      (setv self.sequenceJRadioButton None))
    (when (not-in "simultaneousJRadioButton" (vars self))
      (setv self.simultaneousJRadioButton None))
    (when (not-in "testJLabel" (vars self))
      (setv self.testJLabel None))
    (when (not-in "textJTextField" (vars self))
      (setv self.textJTextField None))
    (when (not-in "timeJTextField" (vars self))
      (setv self.timeJTextField None))
    (when (not-in "titleJLabel" (vars self))
      (setv self.titleJLabel None))
    None)
  (defn __init__ [self #^ KeyboardActionScriptInputInterface keyActionScriptInputInterface]
    (__class__._java_defaults self)
    (import org.allbinary.input.automation.actions.script.condition.processors.input.KeyNameDefaultComboBoxModelFactory [KeyNameDefaultComboBoxModelFactory])
    (import org.allbinary.input.automation.actions.script.condition.processors.input.KeyCharDefaultComboBoxModelFactory [KeyCharDefaultComboBoxModelFactory])
    (import org.allbinary.input.automation.robot.InputRobot [InputRobot])
    (import org.allbinary.input.automation.robot.TempInputRobotNames [TempInputRobotNames])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (self.initComponents)
    (setv self.keyActionScriptInputInterface keyActionScriptInputInterface)
    (setv defaultComboBoxModel (DefaultComboBoxModel))
    (defaultComboBoxModel.addElement TempInputRobotNames.DX_NAME)
    (defaultComboBoxModel.addElement InputRobot.NAME)
    (self.inputAutomationTypeJComboBox.setModel defaultComboBoxModel)
    (self.keyNameJComboBox.setModel (KeyNameDefaultComboBoxModelFactory.getInstance))
    (self.keyIntegerJComboBox.setModel (KeyCharDefaultComboBoxModelFactory.getInstance))
    (cond
      (java_predicate self.keyActionScriptInputInterface "isNormal")
        (do
          (self.normalJRadioButton.setSelected True)
          (self.pressJRadioButton.setSelected False)
          (self.releaseJRadioButton.setSelected False))
      (java_predicate self.keyActionScriptInputInterface "isPress")
        (do
          (self.normalJRadioButton.setSelected False)
          (self.pressJRadioButton.setSelected True)
          (self.releaseJRadioButton.setSelected False))
      (java_predicate self.keyActionScriptInputInterface "isRelease")
        (do
          (self.normalJRadioButton.setSelected False)
          (self.pressJRadioButton.setSelected False)
          (self.releaseJRadioButton.setSelected True)))
    (self.set)
    None)
  (defn set [self]
    (setv inputTypeComboBoxModel (self.inputAutomationTypeJComboBox.getModel))
    (inputTypeComboBoxModel.setSelectedItem (. (self.keyActionScriptInputInterface.getInputRobotInterface) (getName)))
    (self.textJTextField.setText (self.keyActionScriptInputInterface.getText))
    (self.delayJTextField.setText (java_str (self.keyActionScriptInputInterface.getDelayBetweenKeys)))
    (self.timeJTextField.setText (java_str (self.keyActionScriptInputInterface.getTime)))
    (self.keyActionScriptInputInterface.log)
    None)
  (defn updateInputType [self]
    (import org.allbinary.input.automation.robot.InputRobotFactory [InputRobotFactory])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv comboBoxModel (self.inputAutomationTypeJComboBox.getModel))
    (setv selectedItem (comboBoxModel.getSelectedItem))
    (when (not (. (StringValidationUtil.getInstance) (isEmpty selectedItem)))
      (self.keyActionScriptInputInterface.setInputRobotInterface (. (InputRobotFactory.getInstance) (get selectedItem))))
    None)
  (defn getSelectedKey [self]
    (import org.allbinary.input.KeySingletonFactory [KeySingletonFactory])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv comboBoxModel (self.keyNameJComboBox.getModel))
    (setv selectedItem (comboBoxModel.getSelectedItem))
    (when (not (. (StringValidationUtil.getInstance) (isEmpty selectedItem)))
      (return (. (KeySingletonFactory.getHashtable) (get selectedItem))))
    (return None))
  (defn updateKeys [self]
    (setv text (self.textJTextField.getText))
    (self.keyActionScriptInputInterface.setText text)
    None)
  (defn update [self]
    (self.updateInputType)
    (self.updateKeys)
    (self.keyActionScriptInputInterface.setTime (int (int (self.timeJTextField.getText))))
    (self.keyActionScriptInputInterface.log)
    None)
  (defn getKeyActionJDialog [self]
    (return self.keyActionJDialog))
  (defn setKeyActionJDialog [self #^ JDialog keyActionJDialog]
    (setv self.keyActionJDialog keyActionJDialog)
    None)
  (defn initComponents [self]
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (setv self.keyActionJDialog (JDialog))
    (setv self.titleJLabel (JLabel))
    (setv self.addKeyJLabel (JLabel))
    (setv self.keyNameJComboBox (JComboBox))
    (setv self.timeJTextField (JTextField))
    (setv self.holdTimeJLabel (JLabel))
    (setv self.inputAutomationTypeJComboBox (JComboBox))
    (setv self.inputTypeJLabel (JLabel))
    (setv self.delayJTextField (JTextField))
    (setv self.delayBetweenJLabel (JLabel))
    (setv self.testJLabel (JLabel))
    (setv self.textJTextField (JTextField))
    (setv self.pressJRadioButton (JRadioButton))
    (setv self.releaseJRadioButton (JRadioButton))
    (setv self.normalJRadioButton (JRadioButton))
    (setv self.simultaneousJRadioButton (JRadioButton))
    (setv self.sequenceJRadioButton (JRadioButton))
    (setv self.jPanel1 (JPanel))
    (setv self.okJButton (JButton))
    (setv self.keyIntegerJComboBox (JComboBox))
    (setv self.keyActionJButton (JButton))
    (setv self.jLabel1 (JLabel))
    (self.keyActionJDialog.setMinimumSize (Dimension 255 280))
    (self.titleJLabel.setHorizontalAlignment SwingConstants.CENTER)
    (self.titleJLabel.setText "Keyboard Input Options")
    (self.addKeyJLabel.setText "Add Key:")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN69196 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "keyNameJComboBoxActionPerformed") self _java_listener_owner) (keyNameJComboBoxActionPerformed evt))
        None))
    (self.keyNameJComboBox.addActionListener (_JavaListenerN69196))
    (self.timeJTextField.setText (. (CommonPhoneStrings.getInstance) ZERO))
    (self.holdTimeJLabel.setText "Hold Time (ms):")
    (self.inputTypeJLabel.setText "Input Type:")
    (self.delayJTextField.setText (. (CommonPhoneStrings.getInstance) ZERO))
    (self.delayBetweenJLabel.setText "Delay Between Keys (ms):")
    (self.testJLabel.setText "Text:")
    (self.textJTextField.setText (. (CommonPhoneStrings.getInstance) ZERO))
    (self.pressJRadioButton.setText "Press")
    (self.pressJRadioButton.setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
    (self.pressJRadioButton.setMargin (Insets 0 0 0 0))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN69723 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "pressJRadioButtonActionPerformed") self _java_listener_owner) (pressJRadioButtonActionPerformed evt))
        None))
    (self.pressJRadioButton.addActionListener (_JavaListenerN69723))
    (self.releaseJRadioButton.setText "Release")
    (self.releaseJRadioButton.setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
    (self.releaseJRadioButton.setMargin (Insets 0 0 0 0))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN69980 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "releaseJRadioButtonActionPerformed") self _java_listener_owner) (releaseJRadioButtonActionPerformed evt))
        None))
    (self.releaseJRadioButton.addActionListener (_JavaListenerN69980))
    (self.normalJRadioButton.setSelected True)
    (self.normalJRadioButton.setText "Normal")
    (self.normalJRadioButton.setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
    (self.normalJRadioButton.setMargin (Insets 0 0 0 0))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN70267 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "normalJRadioButtonActionPerformed") self _java_listener_owner) (normalJRadioButtonActionPerformed evt))
        None))
    (self.normalJRadioButton.addActionListener (_JavaListenerN70267))
    (self.simultaneousJRadioButton.setSelected True)
    (self.simultaneousJRadioButton.setText "Simultaneous")
    (self.simultaneousJRadioButton.setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
    (self.simultaneousJRadioButton.setMargin (Insets 0 0 0 0))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN70554 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "simultaneousJRadioButtonActionPerformed") self _java_listener_owner) (simultaneousJRadioButtonActionPerformed evt))
        None))
    (self.simultaneousJRadioButton.addActionListener (_JavaListenerN70554))
    (self.sequenceJRadioButton.setText "Sequence")
    (self.sequenceJRadioButton.setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
    (self.sequenceJRadioButton.setMargin (Insets 0 0 0 0))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN70811 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "sequenceJRadioButtonActionPerformed") self _java_listener_owner) (sequenceJRadioButtonActionPerformed evt))
        None))
    (self.sequenceJRadioButton.addActionListener (_JavaListenerN70811))
    (self.okJButton.setText "OK")
    (self.okJButton.setHorizontalTextPosition SwingConstants.CENTER)
    (setv _java_listener_owner self)
    (defclass _JavaListenerN70992 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "okJButtonActionPerformed") self _java_listener_owner) (okJButtonActionPerformed evt))
        None))
    (self.okJButton.addActionListener (_JavaListenerN70992))
    (self.jPanel1.add self.okJButton)
    (setv _java_listener_owner self)
    (defclass _JavaListenerN71138 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "keyIntegerJComboBoxActionPerformed") self _java_listener_owner) (keyIntegerJComboBoxActionPerformed evt))
        None))
    (self.keyIntegerJComboBox.addActionListener (_JavaListenerN71138))
    (setv keyActionJDialogLayout (GroupLayout (self.keyActionJDialog.getContentPane)))
    (. (self.keyActionJDialog.getContentPane) (setLayout keyActionJDialogLayout))
    (keyActionJDialogLayout.setHorizontalGroup (. (keyActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (keyActionJDialogLayout.createSequentialGroup) (addContainerGap) (addGroup (. (keyActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (keyActionJDialogLayout.createSequentialGroup) (addGroup (. (keyActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING False) (addComponent self.addKeyJLabel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE 32767) (addComponent self.inputTypeJLabel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE 32767))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (keyActionJDialogLayout.createParallelGroup GroupLayout.Alignment.TRAILING) (addComponent self.inputAutomationTypeJComboBox 0 148 32767) (addComponent self.textJTextField GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 148 32767) (addGroup (. (keyActionJDialogLayout.createSequentialGroup) (addComponent self.keyNameJComboBox 0 101 32767) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.keyIntegerJComboBox GroupLayout.PREFERRED_SIZE 41 GroupLayout.PREFERRED_SIZE))))))) (addComponent self.testJLabel GroupLayout.PREFERRED_SIZE 60 GroupLayout.PREFERRED_SIZE) (addGroup (. (keyActionJDialogLayout.createSequentialGroup) (addComponent self.normalJRadioButton) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.pressJRadioButton) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.releaseJRadioButton) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED 48 GroupLayout.PREFERRED_SIZE))) (addGroup GroupLayout.Alignment.TRAILING (. (keyActionJDialogLayout.createSequentialGroup) (addComponent self.holdTimeJLabel) (addGap 22 22 22) (addComponent self.timeJTextField GroupLayout.DEFAULT_SIZE 113 32767))) (addGroup (. (keyActionJDialogLayout.createSequentialGroup) (addComponent self.delayBetweenJLabel) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED 15 32767) (addComponent self.delayJTextField GroupLayout.PREFERRED_SIZE 68 GroupLayout.PREFERRED_SIZE))) (addGroup (. (keyActionJDialogLayout.createSequentialGroup) (addComponent self.simultaneousJRadioButton) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.sequenceJRadioButton))))) (addContainerGap))) (addComponent self.titleJLabel GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 229 32767) (addComponent self.jPanel1 GroupLayout.DEFAULT_SIZE 229 32767)))
    (keyActionJDialogLayout.setVerticalGroup (. (keyActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (keyActionJDialogLayout.createSequentialGroup) (addComponent self.titleJLabel) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (keyActionJDialogLayout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.inputTypeJLabel) (addComponent self.inputAutomationTypeJComboBox GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (keyActionJDialogLayout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.addKeyJLabel) (addComponent self.keyIntegerJComboBox GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) (addComponent self.keyNameJComboBox GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (keyActionJDialogLayout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.testJLabel) (addComponent self.textJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (keyActionJDialogLayout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.pressJRadioButton) (addComponent self.normalJRadioButton) (addComponent self.releaseJRadioButton))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (keyActionJDialogLayout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.holdTimeJLabel) (addComponent self.timeJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (keyActionJDialogLayout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.delayBetweenJLabel) (addComponent self.delayJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (keyActionJDialogLayout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.simultaneousJRadioButton) (addComponent self.sequenceJRadioButton))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.jPanel1 GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) (addContainerGap)))))
    (self.setMinimumSize (Dimension 100 0))
    (self.keyActionJButton.setText "Edit")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN74410 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "keyActionJButtonActionPerformed") self _java_listener_owner) (keyActionJButtonActionPerformed evt))
        None))
    (self.keyActionJButton.addActionListener (_JavaListenerN74410))
    (self.jLabel1.setText "Key:")
    (setv layout (GroupLayout self))
    (self.setLayout layout)
    (layout.setHorizontalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createSequentialGroup) (addComponent self.jLabel1) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED 49 32767) (addComponent self.keyActionJButton)))))
    (layout.setVerticalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.jLabel1) (addComponent self.keyActionJButton)))))
    None)
  (defn prependText [self #^ int integer]
    (when (is-not integer None)
      (setv newKey (+ "&#" (if (is-not (setx _js (str integer)) None) _js "null") ";"))
      (self.textJTextField.setText (+ (if (is-not newKey None) newKey "null") (java_str (self.textJTextField.getText)))))
    None)
  (defn keyIntegerJComboBoxActionPerformed [self #^ ActionEvent evt]
    (self.keyIntegerJComboBox.getSelectedIndex)
    (self.keyNameJComboBox.setSelectedIndex (self.keyIntegerJComboBox.getSelectedIndex))
    None)
  (defn sequenceJRadioButtonActionPerformed [self #^ ActionEvent evt]
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (when (java_predicate self.sequenceJRadioButton "isSelected")
      (self.delayJTextField.setText (. (CommonPhoneStrings.getInstance) ONE))
      (self.simultaneousJRadioButton.setSelected False))
    None)
  (defn simultaneousJRadioButtonActionPerformed [self #^ ActionEvent evt]
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (when (java_predicate self.simultaneousJRadioButton "isSelected")
      (self.delayJTextField.setText (. (CommonPhoneStrings.getInstance) ZERO))
      (self.sequenceJRadioButton.setSelected False))
    None)
  (defn keyNameJComboBoxActionPerformed [self #^ ActionEvent evt]
    (setv integer (self.getSelectedKey))
    (self.prependText integer)
    (self.keyIntegerJComboBox.setSelectedIndex (self.keyNameJComboBox.getSelectedIndex))
    None)
  (defn okJButtonActionPerformed [self #^ ActionEvent evt]
    (try
      (self.update)
      (. (self.getKeyActionJDialog) (setVisible False))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "okButtonActionPerformed" e)))
    None)
  (defn keyActionJButtonActionPerformed [self #^ ActionEvent evt]
    (. (self.getKeyActionJDialog) (setVisible True))
    None)
  (defn normalJRadioButtonActionPerformed [self #^ ActionEvent evt]
    (when (java_predicate self.normalJRadioButton "isSelected")
      (self.keyActionScriptInputInterface.setNormal)
      (self.pressJRadioButton.setSelected False)
      (self.releaseJRadioButton.setSelected False))
    None)
  (defn releaseJRadioButtonActionPerformed [self #^ ActionEvent evt]
    (when (java_predicate self.releaseJRadioButton "isSelected")
      (self.keyActionScriptInputInterface.setRelease True)
      (self.keyActionScriptInputInterface.setPress False)
      (self.pressJRadioButton.setSelected False)
      (self.normalJRadioButton.setSelected False))
    None)
  (defn pressJRadioButtonActionPerformed [self #^ ActionEvent evt]
    (when (java_predicate self.pressJRadioButton "isSelected")
      (self.keyActionScriptInputInterface.setPress True)
      (self.keyActionScriptInputInterface.setRelease False)
      (self.releaseJRadioButton.setSelected False)
      (self.normalJRadioButton.setSelected False))
    None))

; from javax.swing.DefaultComboBoxModel import DefaultComboBoxModel
; from javax.swing.ComboBoxModel import ComboBoxModel
; from org.allbinary.input.KeySingletonFactory import KeySingletonFactory
; from org.allbinary.input.automation.robot.InputRobot import InputRobot
; from org.allbinary.input.automation.robot.InputRobotFactory import InputRobotFactory
; from org.allbinary.input.automation.robot.TempInputRobotNames import TempInputRobotNames
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
; from org.allbinary.string.CommonStrings import CommonStrings
; from java.awt.Dimension import Dimension
; from java.awt.Insets import Insets
; from java.awt.event.ActionEvent import ActionEvent
; from java.awt.event.ActionListener import ActionListener
; from javax.swing.BorderFactory import BorderFactory
; from javax.swing.GroupLayout import GroupLayout
; from javax.swing.JButton import JButton
; from javax.swing.JComboBox import JComboBox
; from javax.swing.JDialog import JDialog
; from javax.swing.JLabel import JLabel
; from javax.swing.JRadioButton import JRadioButton
; from javax.swing.JTextField import JTextField
; from javax.swing.LayoutStyle import LayoutStyle
; from javax.swing.SwingConstants import SwingConstants

