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
(defclass [java_inherited_overloads] GenericProfileActionsJPanel [JPanel]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "genericProfileActions" None))
    (. (vars self) (setdefault "genericProfileActionJPanel" None))
    (. (vars self) (setdefault "blankGenericProfileActionJPanel" None))
    (. (vars self) (setdefault "deleteActionJButton" None))
    (. (vars self) (setdefault "genericProfileActionsJList" None))
    (. (vars self) (setdefault "genericProfileActionsJPanel" None))
    (. (vars self) (setdefault "genericProfileActionsJScrollPane" None))
    (. (vars self) (setdefault "newActionJButton" None))
    (. (vars self) (setdefault "newProfileActionJDialog" None))
    (. (vars self) (setdefault "newProfileActionJLabel" None))
    (. (vars self) (setdefault "newProfileActionJTextField" None))
    (. (vars self) (setdefault "okNewProfileActionJButton" None))
    (. (vars self) (setdefault "saveJButton" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "genericProfileActions" (vars self))
      (setv self.genericProfileActions None))
    (when (not-in "genericProfileActionJPanel" (vars self))
      (setv self.genericProfileActionJPanel None))
    (when (not-in "blankGenericProfileActionJPanel" (vars self))
      (setv self.blankGenericProfileActionJPanel None))
    (when (not-in "deleteActionJButton" (vars self))
      (setv self.deleteActionJButton None))
    (when (not-in "genericProfileActionsJList" (vars self))
      (setv self.genericProfileActionsJList None))
    (when (not-in "genericProfileActionsJPanel" (vars self))
      (setv self.genericProfileActionsJPanel None))
    (when (not-in "genericProfileActionsJScrollPane" (vars self))
      (setv self.genericProfileActionsJScrollPane None))
    (when (not-in "newActionJButton" (vars self))
      (setv self.newActionJButton None))
    (when (not-in "newProfileActionJDialog" (vars self))
      (setv self.newProfileActionJDialog None))
    (when (not-in "newProfileActionJLabel" (vars self))
      (setv self.newProfileActionJLabel None))
    (when (not-in "newProfileActionJTextField" (vars self))
      (setv self.newProfileActionJTextField None))
    (when (not-in "okNewProfileActionJButton" (vars self))
      (setv self.okNewProfileActionJButton None))
    (when (not-in "saveJButton" (vars self))
      (setv self.saveJButton None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.initComponents)
    None)
  (defn initComponents [self]
    (setv self.newProfileActionJDialog (JDialog))
    (setv self.newProfileActionJLabel (JLabel))
    (setv self.okNewProfileActionJButton (JButton))
    (setv self.newProfileActionJTextField (JTextField))
    (setv self.genericProfileActionsJPanel (JPanel))
    (setv self.genericProfileActionsJScrollPane (JScrollPane))
    (setv self.genericProfileActionsJList (JList))
    (setv self.newActionJButton (JButton))
    (setv self.deleteActionJButton (JButton))
    (setv self.saveJButton (JButton))
    (setv self.blankGenericProfileActionJPanel (JPanel))
    (self.newProfileActionJDialog.setMinimumSize (Dimension 250 150))
    (self.newProfileActionJDialog.setResizable False)
    (self.newProfileActionJLabel.setText "New Action Name")
    (self.okNewProfileActionJButton.setText "Ok")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN66752 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "okNewProfileActionJButtonActionPerformed") self _java_listener_owner) (okNewProfileActionJButtonActionPerformed evt))
        None))
    (self.okNewProfileActionJButton.addActionListener (_JavaListenerN66752))
    (setv newProfileActionJDialogLayout (GroupLayout (self.newProfileActionJDialog.getContentPane)))
    (. (self.newProfileActionJDialog.getContentPane) (setLayout newProfileActionJDialogLayout))
    (newProfileActionJDialogLayout.setHorizontalGroup (. (newProfileActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (newProfileActionJDialogLayout.createSequentialGroup) (addGroup (. (newProfileActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (newProfileActionJDialogLayout.createSequentialGroup) (addGap 93 93 93) (addComponent self.okNewProfileActionJButton))) (addGroup (. (newProfileActionJDialogLayout.createSequentialGroup) (addGap 75 75 75) (addComponent self.newProfileActionJLabel))) (addGroup (. (newProfileActionJDialogLayout.createSequentialGroup) (addGap 29 29 29) (addComponent self.newProfileActionJTextField GroupLayout.PREFERRED_SIZE 178 GroupLayout.PREFERRED_SIZE))))) (addContainerGap 34 32767)))))
    (newProfileActionJDialogLayout.setVerticalGroup (. (newProfileActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup GroupLayout.Alignment.TRAILING (. (newProfileActionJDialogLayout.createSequentialGroup) (addContainerGap) (addComponent self.newProfileActionJLabel) (addGap 21 21 21) (addComponent self.newProfileActionJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED 20 32767) (addComponent self.okNewProfileActionJButton) (addContainerGap)))))
    (self.genericProfileActionsJPanel.setPreferredSize (Dimension 10000 10000))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN67750 [ListSelectionListener]
      (defn valueChanged [self #^ ListSelectionEvent evt]
        (. (if (hasattr self "genericProfileActionsJListValueChanged") self _java_listener_owner) (genericProfileActionsJListValueChanged evt))
        None))
    (self.genericProfileActionsJList.addListSelectionListener (_JavaListenerN67750))
    (self.genericProfileActionsJScrollPane.setViewportView self.genericProfileActionsJList)
    (self.newActionJButton.setText "New")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN67926 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "newActionJButtonActionPerformed") self _java_listener_owner) (newActionJButtonActionPerformed evt))
        None))
    (self.newActionJButton.addActionListener (_JavaListenerN67926))
    (self.deleteActionJButton.setText "Delete")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN68065 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "deleteActionJButtonActionPerformed") self _java_listener_owner) (deleteActionJButtonActionPerformed evt))
        None))
    (self.deleteActionJButton.addActionListener (_JavaListenerN68065))
    (self.saveJButton.setText "Save")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN68204 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "saveJButtonActionPerformed") self _java_listener_owner) (saveJButtonActionPerformed evt))
        None))
    (self.saveJButton.addActionListener (_JavaListenerN68204))
    (self.blankGenericProfileActionJPanel.setMinimumSize (Dimension 500 300))
    (setv blankGenericProfileActionJPanelLayout (GroupLayout self.blankGenericProfileActionJPanel))
    (self.blankGenericProfileActionJPanel.setLayout blankGenericProfileActionJPanelLayout)
    (blankGenericProfileActionJPanelLayout.setHorizontalGroup (. (blankGenericProfileActionJPanelLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGap 0 500 32767)))
    (blankGenericProfileActionJPanelLayout.setVerticalGroup (. (blankGenericProfileActionJPanelLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGap 0 296 32767)))
    (setv genericProfileActionsJPanelLayout (GroupLayout self.genericProfileActionsJPanel))
    (self.genericProfileActionsJPanel.setLayout genericProfileActionsJPanelLayout)
    (genericProfileActionsJPanelLayout.setHorizontalGroup (. (genericProfileActionsJPanelLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (genericProfileActionsJPanelLayout.createSequentialGroup) (addComponent self.genericProfileActionsJScrollPane GroupLayout.PREFERRED_SIZE 95 GroupLayout.PREFERRED_SIZE) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.blankGenericProfileActionJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE 32767))) (addGroup (. (genericProfileActionsJPanelLayout.createSequentialGroup) (addComponent self.newActionJButton) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.deleteActionJButton) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.saveJButton) (addContainerGap)))))
    (genericProfileActionsJPanelLayout.setVerticalGroup (. (genericProfileActionsJPanelLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (genericProfileActionsJPanelLayout.createSequentialGroup) (addGroup (. (genericProfileActionsJPanelLayout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.newActionJButton) (addComponent self.deleteActionJButton) (addComponent self.saveJButton))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (genericProfileActionsJPanelLayout.createParallelGroup GroupLayout.Alignment.LEADING False) (addComponent self.blankGenericProfileActionJPanel 0 296 32767) (addComponent self.genericProfileActionsJScrollPane GroupLayout.DEFAULT_SIZE 296 32767))) (addContainerGap GroupLayout.DEFAULT_SIZE 32767)))))
    (setv layout (GroupLayout self))
    (self.setLayout layout)
    (layout.setHorizontalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createSequentialGroup) (addComponent self.genericProfileActionsJPanel GroupLayout.PREFERRED_SIZE 596 GroupLayout.PREFERRED_SIZE) (addContainerGap GroupLayout.DEFAULT_SIZE 32767)))))
    (layout.setVerticalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addComponent self.genericProfileActionsJPanel GroupLayout.PREFERRED_SIZE 336 GroupLayout.PREFERRED_SIZE)))
    None)
  (defn setModel [self]
    (import org.allbinary.input.automation.module.DefaultListModelHelper [DefaultListModelHelper])
    (setv defaultListModelHelper (. (self.getGenericProfileActions) (getDefaultListModelHelper)))
    (when (> (. (defaultListModelHelper.getListModel) (getSize)) 0)
      (self.genericProfileActionsJList.setModel (defaultListModelHelper.getListModel)))
    None)
  (defn saveJButtonActionPerformed [self #^ ActionEvent evt]
    (try
      (. (self.getGenericProfileActions) (save))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "saveJButtonActionPerformed" e)))
    None)
  (defn updateProfileActionUI [self #^ str profileActionNameString]
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel [GenericProfileActionJPanel])
    (self.blankGenericProfileActionJPanel.removeAll)
    (when (is-not profileActionNameString None)
      (setv genericProfileAction (. (self.getGenericProfileActions) (getAction profileActionNameString)))
      (self.setGenericProfileActionJPanel (GenericProfileActionJPanel))
      (. (self.getGenericProfileActionJPanel) (setGenericProfileAction genericProfileAction))
      (. (self.getGenericProfileActionJPanel) (updateProfileActionUI))
      (setv layout (self.blankGenericProfileActionJPanel.getLayout))
      (layout.setHorizontalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGap 0 395 32767) (addComponent (self.getGenericProfileActionJPanel) GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)))
      (layout.setVerticalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGap 0 256 32767) (addComponent (self.getGenericProfileActionJPanel) GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)))
      (self.logUtil.putF "Setting Configuration Profile Actions JPanel" self "genericProfileActionsJListValueChanged"))
    None)
  (defn genericProfileActionsJListValueChanged [self #^ ListSelectionEvent evt]
    (try
      (setv profileActionNameString (self.genericProfileActionsJList.getSelectedValue))
      (self.updateProfileActionUI profileActionNameString)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "genericProfileActionsJListValueChanged" e)))
    None)
  (defn okNewProfileActionJButtonActionPerformed [self #^ ActionEvent evt]
    (try
      (setv newActionName (self.newProfileActionJTextField.getText))
      (. (self.getGenericProfileActions) (add newActionName))
      (self.setModel)
      (self.genericProfileActionsJList.setSelectedValue newActionName True)
      (self.newProfileActionJDialog.setVisible False)
      (self.updateProfileActionUI newActionName)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "okNewProfileActionJButtonActionPerformed" e)))
    None)
  (defn deleteActionJButtonActionPerformed [self #^ ActionEvent evt]
    (try
      (setv anyType (self.genericProfileActionsJList.getSelectedValues))
      (for [index (range 0 (len anyType))]
        (setv nextSelectedValueString (get anyType index))
        (. (self.getGenericProfileActions) (remove nextSelectedValueString)))
      (self.selectFirstElement)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "deleteActionJButtonActionPerformed" e)))
    None)
  (defn selectFirstElement [self]
    (self.setModel)
    (if (> (. (self.genericProfileActionsJList.getModel) (getSize)) 0)
      (do
        (self.genericProfileActionsJList.setSelectedValue (. (self.genericProfileActionsJList.getModel) (getElementAt 0)) True)
        (self.updateProfileActionUI (. (self.genericProfileActionsJList.getModel) (getElementAt 0))))
      (do
        (self.blankGenericProfileActionJPanel.removeAll)
        (self.blankGenericProfileActionJPanel.repaint)))
    None)
  (defn getGenericProfileActionJPanel [self]
    (return self.genericProfileActionJPanel))
  (defn setGenericProfileActionJPanel [self #^ GenericProfileActionJPanel genericProfileActionJPanel]
    (setv self.genericProfileActionJPanel genericProfileActionJPanel)
    None)
  (defn getGenericProfileActions [self]
    (return self.genericProfileActions))
  (defn setGenericProfileActions [self #^ GenericProfileActions genericProfileActions]
    (setv self.genericProfileActions genericProfileActions)
    None)
  (defn newActionJButtonActionPerformed [self #^ ActionEvent evt]
    (self.newProfileActionJDialog.setVisible True)
    None))

; from org.allbinary.input.automation.module.DefaultListModelHelper import DefaultListModelHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from java.awt.Dimension import Dimension
; from java.awt.event.ActionEvent import ActionEvent
; from java.awt.event.ActionListener import ActionListener
; from javax.swing.GroupLayout import GroupLayout
; from javax.swing.JButton import JButton
; from javax.swing.JDialog import JDialog
; from javax.swing.JLabel import JLabel
; from javax.swing.JList import JList
; from javax.swing.JScrollPane import JScrollPane
; from javax.swing.JTextField import JTextField
; from javax.swing.LayoutStyle import LayoutStyle
; from javax.swing.event.ListSelectionEvent import ListSelectionEvent
; from javax.swing.event.ListSelectionListener import ListSelectionListener

