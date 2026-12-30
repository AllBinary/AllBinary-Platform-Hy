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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; from javax.swing.JPanel import JPanel
(defclass [java_inherited_overloads] InputAutomationTypeJPanel [JPanel]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "inputAutomationTypeJComboBox" None))
    (. (vars self) (setdefault "jLabel1" None))
    None)
  (defn _init_fields [self]
    (when (not-in "inputAutomationTypeJComboBox" (vars self))
      (setv self.inputAutomationTypeJComboBox None))
    (when (not-in "jLabel1" (vars self))
      (setv self.jLabel1 None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.initComponents)
    None)
  (defn getInputAutomationTypeJComboBox [self]
    (return self.inputAutomationTypeJComboBox))
  (defn setInputAutomationTypeJComboBox [self #^ JComboBox inputAutomationTypeJComboBox]
    (setv self.inputAutomationTypeJComboBox inputAutomationTypeJComboBox)
    None)
  (defn initComponents [self]
    (setv self.inputAutomationTypeJComboBox (JComboBox))
    (setv self.jLabel1 (JLabel))
    (self.inputAutomationTypeJComboBox.setModel (DefaultComboBoxModel ["DirectX" "DirectX 8" "Low Level" "Java Robot"]))
    (self.jLabel1.setText "Input Type:")
    (setv layout (GroupLayout self))
    (self.setLayout layout)
    (layout.setHorizontalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createSequentialGroup) (addComponent self.jLabel1) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.inputAutomationTypeJComboBox 0 98 32767)))))
    (layout.setVerticalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.jLabel1) (addComponent self.inputAutomationTypeJComboBox GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)))))
    None))

; from javax.swing.DefaultComboBoxModel import DefaultComboBoxModel
; from javax.swing.GroupLayout import GroupLayout
; from javax.swing.JComboBox import JComboBox
; from javax.swing.JLabel import JLabel
; from javax.swing.LayoutStyle import LayoutStyle

