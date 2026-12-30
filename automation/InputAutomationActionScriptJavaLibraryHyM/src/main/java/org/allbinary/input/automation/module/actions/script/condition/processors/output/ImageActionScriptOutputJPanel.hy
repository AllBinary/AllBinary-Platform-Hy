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
; package org.allbinary.input.automation.module.actions.script.condition.processors.output
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
; from javax.swing.JPanel import JPanel
(defclass [java_inherited_overloads] ImageActionScriptOutputJPanel [JPanel]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "capturedImageActionScriptOutputInterface" None))
    (. (vars self) (setdefault "capturedImageActionJButton" None))
    (. (vars self) (setdefault "capturedImageActionJDialog" None))
    (. (vars self) (setdefault "displayJCheckBox" None))
    (. (vars self) (setdefault "itemTypesJList" None))
    (. (vars self) (setdefault "jLabel1" None))
    (. (vars self) (setdefault "jScrollPane1" None))
    (. (vars self) (setdefault "okJButton" None))
    (. (vars self) (setdefault "saveJCheckBox" None))
    (. (vars self) (setdefault "titleJLabel" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "capturedImageActionScriptOutputInterface" (vars self))
      (setv self.capturedImageActionScriptOutputInterface None))
    (when (not-in "capturedImageActionJButton" (vars self))
      (setv self.capturedImageActionJButton None))
    (when (not-in "capturedImageActionJDialog" (vars self))
      (setv self.capturedImageActionJDialog None))
    (when (not-in "displayJCheckBox" (vars self))
      (setv self.displayJCheckBox None))
    (when (not-in "itemTypesJList" (vars self))
      (setv self.itemTypesJList None))
    (when (not-in "jLabel1" (vars self))
      (setv self.jLabel1 None))
    (when (not-in "jScrollPane1" (vars self))
      (setv self.jScrollPane1 None))
    (when (not-in "okJButton" (vars self))
      (setv self.okJButton None))
    (when (not-in "saveJCheckBox" (vars self))
      (setv self.saveJCheckBox None))
    (when (not-in "titleJLabel" (vars self))
      (setv self.titleJLabel None))
    None)
  (defn __init__ [self #^ ImageActionScriptOutputInterface capturedImageActionScriptOutputInterface]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (self.initComponents)
    (setv self.capturedImageActionScriptOutputInterface capturedImageActionScriptOutputInterface)
    (self.set)
    None)
  (defn set [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.input.media.image.InputImageType [InputImageType])
    (self.setImageTypeJlistModel)
    (setv imageTypes (self.capturedImageActionScriptOutputInterface.getImageTypes))
    (setv vector (imageTypes.getVector))
    (setv selectedArray (* [0] (vector.size)))
    (setv size (vector.size))
    (for [index (range 0 size)]
      (setv imageType (vector.get index))
      (setv (get selectedArray (if (< index 1073741823) (- (setx index (+ index 1)) 1) (if (!= index 2147483647) (- (setx index (+ index 1)) 1) (+ (setx index (- 2147483648)) 4294967295)))) (imageType.getIndex)))
    (self.itemTypesJList.setSelectedIndices selectedArray)
    (when (java_predicate self.capturedImageActionScriptOutputInterface "isSaved")
      (self.saveJCheckBox.setSelected True))
    (when (java_predicate self.capturedImageActionScriptOutputInterface "isSaved")
      (self.displayJCheckBox.setSelected True))
    (self.capturedImageActionScriptOutputInterface.log)
    None)
  (defn update [self]
    (import org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageTypes [ImageTypes])
    (setv anyType (self.itemTypesJList.getSelectedValues))
    (setv imageTypes (ImageTypes.valueOf anyType))
    (self.capturedImageActionScriptOutputInterface.setImageTypes imageTypes)
    (if (java_predicate self.saveJCheckBox "isSelected")
      (self.capturedImageActionScriptOutputInterface.setSaved True)
      (self.capturedImageActionScriptOutputInterface.setSaved False))
    (if (java_predicate self.displayJCheckBox "isSelected")
      (self.capturedImageActionScriptOutputInterface.setDisplay True)
      (self.capturedImageActionScriptOutputInterface.setDisplay False))
    (self.capturedImageActionScriptOutputInterface.log)
    None)
  (defn setImageTypeJlistModel [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.input.media.image.InputImageType [InputImageType])
    (setv defaultListModel (DefaultListModel))
    (setv vector (InputImageType.getAllAsVector))
    (setv size (vector.size))
    (for [index (range 0 size)]
      (setv imageType (vector.get index))
      (defaultListModel.addElement (imageType.getName)))
    (self.itemTypesJList.setModel defaultListModel)
    None)
  (defn getCapturedImageActionJDialog [self]
    (return self.capturedImageActionJDialog))
  (defn setCapturedImageActionJDialog [self #^ JDialog capturedImageActionJDialog]
    (setv self.capturedImageActionJDialog capturedImageActionJDialog)
    None)
  (defn initComponents [self]
    (setv self.capturedImageActionJDialog (JDialog))
    (setv self.titleJLabel (JLabel))
    (setv self.okJButton (JButton))
    (setv self.saveJCheckBox (JCheckBox))
    (setv self.displayJCheckBox (JCheckBox))
    (setv self.jScrollPane1 (JScrollPane))
    (setv self.itemTypesJList (JList))
    (setv self.capturedImageActionJButton (JButton))
    (setv self.jLabel1 (JLabel))
    (self.capturedImageActionJDialog.setMinimumSize (Dimension 250 250))
    (self.titleJLabel.setText "Image Output Options")
    (self.okJButton.setText "OK")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN68305 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "okJButtonActionPerformed") self _java_listener_owner) (okJButtonActionPerformed evt))
        None))
    (self.okJButton.addActionListener (_JavaListenerN68305))
    (self.saveJCheckBox.setText "Save To File")
    (self.saveJCheckBox.setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
    (self.saveJCheckBox.setMargin (Insets 0 0 0 0))
    (self.displayJCheckBox.setText "Display")
    (self.displayJCheckBox.setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
    (self.displayJCheckBox.setMargin (Insets 0 0 0 0))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN68710 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "displayJCheckBoxActionPerformed") self _java_listener_owner) (displayJCheckBoxActionPerformed evt))
        None))
    (self.displayJCheckBox.addActionListener (_JavaListenerN68710))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN68819 [AbstractListModel]
      (defn __init__ [self #* _java_args]
        (. (super) (__init__ #* _java_args))
        (setv self.strings ["Item 1" "Item 2" "Item 3" "Item 4" "Item 5"])
        None)
      (defn getSize [self]
        (return (len self.strings)))
      (defn getElementAt [self #^ int i]
        (return (get self.strings i))))
    (self.itemTypesJList.setModel (_JavaListenerN68819))
    (self.jScrollPane1.setViewportView self.itemTypesJList)
    (setv capturedImageActionJDialogLayout (GroupLayout (self.capturedImageActionJDialog.getContentPane)))
    (. (self.capturedImageActionJDialog.getContentPane) (setLayout capturedImageActionJDialogLayout))
    (capturedImageActionJDialogLayout.setHorizontalGroup (. (capturedImageActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (capturedImageActionJDialogLayout.createSequentialGroup) (addGroup (. (capturedImageActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (capturedImageActionJDialogLayout.createSequentialGroup) (addGap 61 61 61) (addComponent self.titleJLabel))) (addGroup (. (capturedImageActionJDialogLayout.createSequentialGroup) (addContainerGap) (addGroup (. (capturedImageActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (capturedImageActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addComponent self.displayJCheckBox) (addComponent self.saveJCheckBox GroupLayout.Alignment.TRAILING))) (addGroup (. (capturedImageActionJDialogLayout.createSequentialGroup) (addGap 84 84 84) (addComponent self.okJButton))))))) (addGroup (. (capturedImageActionJDialogLayout.createSequentialGroup) (addContainerGap) (addComponent self.jScrollPane1 GroupLayout.DEFAULT_SIZE 216 32767))))) (addContainerGap)))))
    (capturedImageActionJDialogLayout.setVerticalGroup (. (capturedImageActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (capturedImageActionJDialogLayout.createSequentialGroup) (addComponent self.titleJLabel) (addGap 5 5 5) (addComponent self.jScrollPane1 GroupLayout.DEFAULT_SIZE 105 32767) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.saveJCheckBox) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.displayJCheckBox) (addGap 9 9 9) (addComponent self.okJButton) (addContainerGap)))))
    (self.setMinimumSize (Dimension 100 0))
    (self.capturedImageActionJButton.setText "Edit")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN70175 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "capturedImageActionJButtonActionPerformed") self _java_listener_owner) (capturedImageActionJButtonActionPerformed evt))
        None))
    (self.capturedImageActionJButton.addActionListener (_JavaListenerN70175))
    (self.jLabel1.setText "Capture Image:")
    (setv layout (GroupLayout self))
    (self.setLayout layout)
    (layout.setHorizontalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createSequentialGroup) (addComponent self.jLabel1) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED GroupLayout.DEFAULT_SIZE 32767) (addComponent self.capturedImageActionJButton)))))
    (layout.setVerticalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.jLabel1) (addComponent self.capturedImageActionJButton)))))
    None)
  (defn displayJCheckBoxActionPerformed [self #^ ActionEvent evt]
    None)
  (defn okJButtonActionPerformed [self #^ ActionEvent evt]
    (self.update)
    (. (self.getCapturedImageActionJDialog) (setVisible False))
    None)
  (defn capturedImageActionJButtonActionPerformed [self #^ ActionEvent evt]
    (. (self.getCapturedImageActionJDialog) (setVisible True))
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.swing.DefaultListModel import DefaultListModel
; from org.allbinary.input.media.image.InputImageType import InputImageType
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from java.awt.Dimension import Dimension
; from java.awt.Insets import Insets
; from java.awt.event.ActionEvent import ActionEvent
; from java.awt.event.ActionListener import ActionListener
; from javax.swing.AbstractListModel import AbstractListModel
; from javax.swing.BorderFactory import BorderFactory
; from javax.swing.GroupLayout import GroupLayout
; from javax.swing.JButton import JButton
; from javax.swing.JCheckBox import JCheckBox
; from javax.swing.JDialog import JDialog
; from javax.swing.JLabel import JLabel
; from javax.swing.JList import JList
; from javax.swing.JScrollPane import JScrollPane
; from javax.swing.LayoutStyle import LayoutStyle

