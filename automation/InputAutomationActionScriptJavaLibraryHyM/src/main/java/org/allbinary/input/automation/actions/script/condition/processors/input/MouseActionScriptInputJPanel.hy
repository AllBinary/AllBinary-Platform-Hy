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
(defclass [java_inherited_overloads] MouseActionScriptInputJPanel [JPanel]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "mouseActionScriptInputInterface" None))
    (. (vars self) (setdefault "button1JCheckBox" None))
    (. (vars self) (setdefault "button2JCheckBox" None))
    (. (vars self) (setdefault "inputAutomationTypeJComboBox" None))
    (. (vars self) (setdefault "inputTypeJLabel" None))
    (. (vars self) (setdefault "jLabel1" None))
    (. (vars self) (setdefault "jLabel2" None))
    (. (vars self) (setdefault "jLabel3" None))
    (. (vars self) (setdefault "jLabel4" None))
    (. (vars self) (setdefault "jLabel5" None))
    (. (vars self) (setdefault "jLabel6" None))
    (. (vars self) (setdefault "mouseActionJButton" None))
    (. (vars self) (setdefault "mouseActionJDialog" None))
    (. (vars self) (setdefault "mouseDelayJTextField" None))
    (. (vars self) (setdefault "mouseXJTextField" None))
    (. (vars self) (setdefault "mouseYJTextField" None))
    (. (vars self) (setdefault "okJButton" None))
    (. (vars self) (setdefault "titleJLabel" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "mouseActionScriptInputInterface" (vars self))
      (setv self.mouseActionScriptInputInterface None))
    (when (not-in "button1JCheckBox" (vars self))
      (setv self.button1JCheckBox None))
    (when (not-in "button2JCheckBox" (vars self))
      (setv self.button2JCheckBox None))
    (when (not-in "inputAutomationTypeJComboBox" (vars self))
      (setv self.inputAutomationTypeJComboBox None))
    (when (not-in "inputTypeJLabel" (vars self))
      (setv self.inputTypeJLabel None))
    (when (not-in "jLabel1" (vars self))
      (setv self.jLabel1 None))
    (when (not-in "jLabel2" (vars self))
      (setv self.jLabel2 None))
    (when (not-in "jLabel3" (vars self))
      (setv self.jLabel3 None))
    (when (not-in "jLabel4" (vars self))
      (setv self.jLabel4 None))
    (when (not-in "jLabel5" (vars self))
      (setv self.jLabel5 None))
    (when (not-in "jLabel6" (vars self))
      (setv self.jLabel6 None))
    (when (not-in "mouseActionJButton" (vars self))
      (setv self.mouseActionJButton None))
    (when (not-in "mouseActionJDialog" (vars self))
      (setv self.mouseActionJDialog None))
    (when (not-in "mouseDelayJTextField" (vars self))
      (setv self.mouseDelayJTextField None))
    (when (not-in "mouseXJTextField" (vars self))
      (setv self.mouseXJTextField None))
    (when (not-in "mouseYJTextField" (vars self))
      (setv self.mouseYJTextField None))
    (when (not-in "okJButton" (vars self))
      (setv self.okJButton None))
    (when (not-in "titleJLabel" (vars self))
      (setv self.titleJLabel None))
    None)
  (defn __init__ [self #^ MouseActionScriptInputInterface mouseActionScriptInputInterface]
    (__class__._java_defaults self)
    (import org.allbinary.input.automation.robot.InputRobot [InputRobot])
    (import org.allbinary.input.automation.robot.TempInputRobotNames [TempInputRobotNames])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.logUtil.putF (+ (if (is-not (setx _js (. (CommonLabels.getInstance) START)) None) _js "null") (java_str mouseActionScriptInputInterface)) self self.commonStrings.CONSTRUCTOR)
    (self.initComponents)
    (setv self.mouseActionScriptInputInterface mouseActionScriptInputInterface)
    (setv defaultComboBoxModel (DefaultComboBoxModel))
    (defaultComboBoxModel.addElement TempInputRobotNames.LOW_NAME)
    (defaultComboBoxModel.addElement TempInputRobotNames.SYS_NAME)
    (defaultComboBoxModel.addElement InputRobot.NAME)
    (self.inputAutomationTypeJComboBox.setModel defaultComboBoxModel)
    (self.set)
    None)
  (defn set [self]
    (setv inputTypeComboBoxModel (self.inputAutomationTypeJComboBox.getModel))
    (inputTypeComboBoxModel.setSelectedItem (. (self.mouseActionScriptInputInterface.getInputRobotInterface) (getName)))
    (if (!= (& (self.mouseActionScriptInputInterface.getButtonClicks) InputEvent.BUTTON1_MASK) 0)
      (self.button1JCheckBox.setSelected True)
      (self.button1JCheckBox.setSelected False))
    (if (!= (& (self.mouseActionScriptInputInterface.getButtonClicks) InputEvent.BUTTON2_MASK) 0)
      (self.button2JCheckBox.setSelected True)
      (self.button2JCheckBox.setSelected False))
    (self.mouseDelayJTextField.setText (java_str (self.mouseActionScriptInputInterface.getTime)))
    (self.mouseXJTextField.setText (java_str (. (self.mouseActionScriptInputInterface.getPoint) x)))
    (self.mouseYJTextField.setText (java_str (. (self.mouseActionScriptInputInterface.getPoint) y)))
    (self.mouseActionScriptInputInterface.log)
    None)
  (defn updateInputType [self]
    (import org.allbinary.input.automation.robot.InputRobotFactory [InputRobotFactory])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv comboBoxModel (self.inputAutomationTypeJComboBox.getModel))
    (setv selectedItem (comboBoxModel.getSelectedItem))
    (when (not (. (StringValidationUtil.getInstance) (isEmpty selectedItem)))
      (self.mouseActionScriptInputInterface.setInputRobotInterface (. (InputRobotFactory.getInstance) (get selectedItem))))
    None)
  (defn update [self]
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (self.updateInputType)
    (self.mouseActionScriptInputInterface.setTime (int (self.mouseDelayJTextField.getText)))
    (self.logUtil.putF (+ "Button State: " (java_str (self.mouseActionScriptInputInterface.getButtonClicks))) self "update")
    (if (java_predicate self.button1JCheckBox "isSelected")
      (when (= (& (self.mouseActionScriptInputInterface.getButtonClicks) InputEvent.BUTTON1_MASK) 0)
        (self.mouseActionScriptInputInterface.setButtonClicks (| (self.mouseActionScriptInputInterface.getButtonClicks) InputEvent.BUTTON1_MASK))
        (self.logUtil.putF (+ "Button 1 Selected: " (java_str (self.mouseActionScriptInputInterface.getButtonClicks))) self "update"))
      (when (!= (& (self.mouseActionScriptInputInterface.getButtonClicks) InputEvent.BUTTON1_MASK) 0)
        (self.mouseActionScriptInputInterface.setButtonClicks (^ (self.mouseActionScriptInputInterface.getButtonClicks) InputEvent.BUTTON1_MASK))
        (self.logUtil.putF (+ "Button 1 Deselected: " (java_str (self.mouseActionScriptInputInterface.getButtonClicks))) self "update")))
    (if (java_predicate self.button2JCheckBox "isSelected")
      (when (= (& (self.mouseActionScriptInputInterface.getButtonClicks) InputEvent.BUTTON2_MASK) 0)
        (self.mouseActionScriptInputInterface.setButtonClicks (| (self.mouseActionScriptInputInterface.getButtonClicks) InputEvent.BUTTON2_MASK))
        (self.logUtil.putF (+ "Button 2 Selected: " (java_str (self.mouseActionScriptInputInterface.getButtonClicks))) self "update"))
      (when (!= (& (self.mouseActionScriptInputInterface.getButtonClicks) InputEvent.BUTTON2_MASK) 0)
        (self.mouseActionScriptInputInterface.setButtonClicks (^ (self.mouseActionScriptInputInterface.getButtonClicks) InputEvent.BUTTON2_MASK))
        (self.logUtil.putF (+ "Button 2 Deselected: " (java_str (self.mouseActionScriptInputInterface.getButtonClicks))) self "update")))
    (setv mouseXString (self.mouseXJTextField.getText))
    (when (and (not (. (StringValidationUtil.getInstance) (isEmpty mouseXString))) (. (StringValidationUtil.getInstance) (isNumber mouseXString)))
      (setattr (setx _jt0 (self.mouseActionScriptInputInterface.getPoint)) "x" (java_parse_int mouseXString 10)))
    (setv mouseYString (self.mouseYJTextField.getText))
    (when (and (not (. (StringValidationUtil.getInstance) (isEmpty mouseYString))) (. (StringValidationUtil.getInstance) (isNumber mouseYString)))
      (setattr (setx _jt0 (self.mouseActionScriptInputInterface.getPoint)) "y" (java_parse_int mouseYString 10)))
    (self.mouseActionScriptInputInterface.log)
    None)
  (defn getMouseActionJDialog [self]
    (return self.mouseActionJDialog))
  (defn setMouseActionJDialog [self #^ JDialog mouseActionJDialog]
    (setv self.mouseActionJDialog mouseActionJDialog)
    None)
  (defn initComponents [self]
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (setv self.mouseActionJDialog (JDialog))
    (setv self.titleJLabel (JLabel))
    (setv self.okJButton (JButton))
    (setv self.jLabel2 (JLabel))
    (setv self.jLabel3 (JLabel))
    (setv self.button1JCheckBox (JCheckBox))
    (setv self.button2JCheckBox (JCheckBox))
    (setv self.jLabel4 (JLabel))
    (setv self.mouseXJTextField (JTextField))
    (setv self.jLabel5 (JLabel))
    (setv self.mouseYJTextField (JTextField))
    (setv self.inputTypeJLabel (JLabel))
    (setv self.inputAutomationTypeJComboBox (JComboBox))
    (setv self.jLabel6 (JLabel))
    (setv self.mouseDelayJTextField (JTextField))
    (setv self.mouseActionJButton (JButton))
    (setv self.jLabel1 (JLabel))
    (self.mouseActionJDialog.setMinimumSize (Dimension 275 185))
    (self.titleJLabel.setText "Mouse Input Options")
    (self.okJButton.setText "OK")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN69875 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "okJButtonActionPerformed") self _java_listener_owner) (okJButtonActionPerformed evt))
        None))
    (self.okJButton.addActionListener (_JavaListenerN69875))
    (self.jLabel2.setText "Buttons:")
    (self.jLabel3.setText "Move To:")
    (self.button1JCheckBox.setText (. (CommonPhoneStrings.getInstance) ONE))
    (self.button1JCheckBox.setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
    (self.button1JCheckBox.setMargin (Insets 0 0 0 0))
    (self.button2JCheckBox.setText (. (CommonPhoneStrings.getInstance) TWO))
    (self.button2JCheckBox.setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
    (self.button2JCheckBox.setMargin (Insets 0 0 0 0))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN70380 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "button2JCheckBoxActionPerformed") self _java_listener_owner) (button2JCheckBoxActionPerformed evt))
        None))
    (self.button2JCheckBox.addActionListener (_JavaListenerN70380))
    (self.jLabel4.setText "x:")
    (self.mouseXJTextField.setText (. (CommonPhoneStrings.getInstance) ZERO))
    (self.jLabel5.setText "y:")
    (self.mouseYJTextField.setText (. (CommonPhoneStrings.getInstance) ZERO))
    (self.inputTypeJLabel.setText "Input Type:")
    (self.jLabel6.setText "Delay:")
    (self.mouseDelayJTextField.setText "100")
    (setv mouseActionJDialogLayout (GroupLayout (self.mouseActionJDialog.getContentPane)))
    (. (self.mouseActionJDialog.getContentPane) (setLayout mouseActionJDialogLayout))
    (mouseActionJDialogLayout.setHorizontalGroup (. (mouseActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (mouseActionJDialogLayout.createSequentialGroup) (addContainerGap) (addGroup (. (mouseActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addComponent self.inputTypeJLabel) (addGroup GroupLayout.Alignment.TRAILING (. (mouseActionJDialogLayout.createSequentialGroup) (addGroup (. (mouseActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup GroupLayout.Alignment.TRAILING (. (mouseActionJDialogLayout.createSequentialGroup) (addComponent self.jLabel2) (addGap 25 25 25))) (addGroup (. (mouseActionJDialogLayout.createSequentialGroup) (addGroup (. (mouseActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addComponent self.jLabel3) (addComponent self.jLabel6))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED))))) (addGroup (. (mouseActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addComponent self.mouseDelayJTextField GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 154 32767) (addGroup (. (mouseActionJDialogLayout.createSequentialGroup) (addComponent self.titleJLabel) (addGap 45 45 45))) (addGroup GroupLayout.Alignment.TRAILING (. (mouseActionJDialogLayout.createSequentialGroup) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.inputAutomationTypeJComboBox 0 154 32767))) (addGroup (. (mouseActionJDialogLayout.createSequentialGroup) (addComponent self.button1JCheckBox) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.button2JCheckBox))) (addGroup (. (mouseActionJDialogLayout.createSequentialGroup) (addGroup (. (mouseActionJDialogLayout.createParallelGroup GroupLayout.Alignment.TRAILING) (addGroup (. (mouseActionJDialogLayout.createSequentialGroup) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.okJButton))) (addGroup (. (mouseActionJDialogLayout.createSequentialGroup) (addComponent self.jLabel4) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED 5 32767) (addComponent self.mouseXJTextField GroupLayout.PREFERRED_SIZE 59 GroupLayout.PREFERRED_SIZE))))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.jLabel5) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.mouseYJTextField GroupLayout.DEFAULT_SIZE 62 32767))))))))) (addContainerGap)))))
    (mouseActionJDialogLayout.setVerticalGroup (. (mouseActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (mouseActionJDialogLayout.createSequentialGroup) (addComponent self.titleJLabel) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (mouseActionJDialogLayout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.inputTypeJLabel) (addComponent self.inputAutomationTypeJComboBox GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (mouseActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addComponent self.jLabel2 GroupLayout.PREFERRED_SIZE 15 GroupLayout.PREFERRED_SIZE) (addGroup (. (mouseActionJDialogLayout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.button1JCheckBox) (addComponent self.button2JCheckBox))))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (mouseActionJDialogLayout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.jLabel6) (addComponent self.mouseDelayJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (mouseActionJDialogLayout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.jLabel3) (addComponent self.jLabel4) (addComponent self.jLabel5) (addComponent self.mouseYJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) (addComponent self.mouseXJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED GroupLayout.DEFAULT_SIZE 32767) (addComponent self.okJButton) (addContainerGap)))))
    (self.setMinimumSize (Dimension 100 0))
    (self.mouseActionJButton.setText "Edit")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN73409 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "mouseActionJButtonActionPerformed") self _java_listener_owner) (mouseActionJButtonActionPerformed evt))
        None))
    (self.mouseActionJButton.addActionListener (_JavaListenerN73409))
    (self.jLabel1.setText "Mouse:")
    (setv layout (GroupLayout self))
    (self.setLayout layout)
    (layout.setHorizontalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createSequentialGroup) (addComponent self.jLabel1) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED 36 32767) (addComponent self.mouseActionJButton)))))
    (layout.setVerticalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.jLabel1) (addComponent self.mouseActionJButton)))))
    None)
  (defn button2JCheckBoxActionPerformed [self #^ ActionEvent evt]
    None)
  (defn okJButtonActionPerformed [self #^ ActionEvent evt]
    (try
      (self.update)
      (. (self.getMouseActionJDialog) (setVisible False))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "okButtonActionPerformed" e)))
    None)
  (defn mouseActionJButtonActionPerformed [self #^ ActionEvent evt]
    (. (self.getMouseActionJDialog) (setVisible True))
    None))

; from java.awt.event.InputEvent import InputEvent
; from javax.swing.DefaultComboBoxModel import DefaultComboBoxModel
; from javax.swing.ComboBoxModel import ComboBoxModel
; from org.allbinary.input.automation.robot.InputRobot import InputRobot
; from org.allbinary.input.automation.robot.InputRobotFactory import InputRobotFactory
; from org.allbinary.input.automation.robot.TempInputRobotNames import TempInputRobotNames
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
; from org.allbinary.string.CommonStrings import CommonStrings
; from java.awt.Dimension import Dimension
; from java.awt.Insets import Insets
; from java.awt.event.ActionEvent import ActionEvent
; from java.awt.event.ActionListener import ActionListener
; from javax.swing.BorderFactory import BorderFactory
; from javax.swing.GroupLayout import GroupLayout
; from javax.swing.JButton import JButton
; from javax.swing.JCheckBox import JCheckBox
; from javax.swing.JComboBox import JComboBox
; from javax.swing.JDialog import JDialog
; from javax.swing.JLabel import JLabel
; from javax.swing.JTextField import JTextField
; from javax.swing.LayoutStyle import LayoutStyle

