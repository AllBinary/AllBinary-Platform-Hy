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
; package org.allbinary.input.automation.module.generic.configuration
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
; from javax.swing.JPanel import JPanel
(import org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationInterface [GenericModuleConfigurationInterface])
(defclass [java_inherited_overloads] GenericModuleConfigurationJPanel [#* (java_bases JPanel GenericModuleConfigurationInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "stringUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "genericProfiles" None))
    (. (vars self) (setdefault "selectedGenericProfile" None))
    (. (vars self) (setdefault "blankGenericProfileActionsJPanel" None))
    (. (vars self) (setdefault "buttonGroup2" None))
    (. (vars self) (setdefault "captureComparisonJCheckBox" None))
    (. (vars self) (setdefault "captureMotionAnalysisJCheckBox" None))
    (. (vars self) (setdefault "deleteProfileJButton" None))
    (. (vars self) (setdefault "genericJTabbedPane" None))
    (. (vars self) (setdefault "genericProfilesJList" None))
    (. (vars self) (setdefault "genericProfilesJPanel" None))
    (. (vars self) (setdefault "genericProfilesJScrollPane" None))
    (. (vars self) (setdefault "jLabel1" None))
    (. (vars self) (setdefault "jLabel2" None))
    (. (vars self) (setdefault "jLabel3" None))
    (. (vars self) (setdefault "jPanel1" None))
    (. (vars self) (setdefault "newProfileJButton" None))
    (. (vars self) (setdefault "newProfileJDialog" None))
    (. (vars self) (setdefault "newProfileNameJLabel" None))
    (. (vars self) (setdefault "newProfileNameJTextField" None))
    (. (vars self) (setdefault "okNewProfileJButton" None))
    (. (vars self) (setdefault "savedCaptureJRadioButton" None))
    (. (vars self) (setdefault "screenCaptureJRadioButton" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.stringUtil (StringUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "genericProfiles" (vars self))
      (setv self.genericProfiles None))
    (when (not-in "selectedGenericProfile" (vars self))
      (setv self.selectedGenericProfile None))
    (when (not-in "blankGenericProfileActionsJPanel" (vars self))
      (setv self.blankGenericProfileActionsJPanel None))
    (when (not-in "buttonGroup2" (vars self))
      (setv self.buttonGroup2 None))
    (when (not-in "captureComparisonJCheckBox" (vars self))
      (setv self.captureComparisonJCheckBox None))
    (when (not-in "captureMotionAnalysisJCheckBox" (vars self))
      (setv self.captureMotionAnalysisJCheckBox None))
    (when (not-in "deleteProfileJButton" (vars self))
      (setv self.deleteProfileJButton None))
    (when (not-in "genericJTabbedPane" (vars self))
      (setv self.genericJTabbedPane None))
    (when (not-in "genericProfilesJList" (vars self))
      (setv self.genericProfilesJList None))
    (when (not-in "genericProfilesJPanel" (vars self))
      (setv self.genericProfilesJPanel None))
    (when (not-in "genericProfilesJScrollPane" (vars self))
      (setv self.genericProfilesJScrollPane None))
    (when (not-in "jLabel1" (vars self))
      (setv self.jLabel1 None))
    (when (not-in "jLabel2" (vars self))
      (setv self.jLabel2 None))
    (when (not-in "jLabel3" (vars self))
      (setv self.jLabel3 None))
    (when (not-in "jPanel1" (vars self))
      (setv self.jPanel1 None))
    (when (not-in "newProfileJButton" (vars self))
      (setv self.newProfileJButton None))
    (when (not-in "newProfileJDialog" (vars self))
      (setv self.newProfileJDialog None))
    (when (not-in "newProfileNameJLabel" (vars self))
      (setv self.newProfileNameJLabel None))
    (when (not-in "newProfileNameJTextField" (vars self))
      (setv self.newProfileNameJTextField None))
    (when (not-in "okNewProfileJButton" (vars self))
      (setv self.okNewProfileJButton None))
    (when (not-in "savedCaptureJRadioButton" (vars self))
      (setv self.savedCaptureJRadioButton None))
    (when (not-in "screenCaptureJRadioButton" (vars self))
      (setv self.screenCaptureJRadioButton None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles [GenericProfiles])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.initComponents)
    (self.setGenericProfiles (GenericProfiles GenericProfiles.DEFAULT_FILE))
    (self.selectFirstElement)
    None)
  (defn initComponents [self]
    (setv self.newProfileJDialog (JDialog))
    (setv self.okNewProfileJButton (JButton))
    (setv self.newProfileNameJLabel (JLabel))
    (setv self.newProfileNameJTextField (JTextField))
    (setv self.buttonGroup2 (ButtonGroup))
    (setv self.genericJTabbedPane (JTabbedPane))
    (setv self.genericProfilesJPanel (JPanel))
    (setv self.genericProfilesJScrollPane (JScrollPane))
    (setv self.genericProfilesJList (JList))
    (setv self.newProfileJButton (JButton))
    (setv self.deleteProfileJButton (JButton))
    (setv self.jPanel1 (JPanel))
    (setv self.screenCaptureJRadioButton (JRadioButton))
    (setv self.jLabel1 (JLabel))
    (setv self.jLabel2 (JLabel))
    (setv self.savedCaptureJRadioButton (JRadioButton))
    (setv self.captureMotionAnalysisJCheckBox (JCheckBox))
    (setv self.captureComparisonJCheckBox (JCheckBox))
    (setv self.jLabel3 (JLabel))
    (setv self.blankGenericProfileActionsJPanel (JPanel))
    (self.newProfileJDialog.setMinimumSize (Dimension 250 150))
    (self.newProfileJDialog.setResizable False)
    (self.okNewProfileJButton.setText "Ok")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN67566 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "okNewProfileJButtonActionPerformed") self _java_listener_owner) (okNewProfileJButtonActionPerformed evt))
        None))
    (self.okNewProfileJButton.addActionListener (_JavaListenerN67566))
    (self.newProfileNameJLabel.setText "New Profile Name")
    (setv newProfileJDialogLayout (GroupLayout (self.newProfileJDialog.getContentPane)))
    (. (self.newProfileJDialog.getContentPane) (setLayout newProfileJDialogLayout))
    (newProfileJDialogLayout.setHorizontalGroup (. (newProfileJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (newProfileJDialogLayout.createSequentialGroup) (addGroup (. (newProfileJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (newProfileJDialogLayout.createSequentialGroup) (addGap 80 80 80) (addComponent self.newProfileNameJLabel))) (addGroup (. (newProfileJDialogLayout.createSequentialGroup) (addGap 30 30 30) (addComponent self.newProfileNameJTextField GroupLayout.PREFERRED_SIZE 180 GroupLayout.PREFERRED_SIZE))) (addGroup (. (newProfileJDialogLayout.createSequentialGroup) (addGap 100 100 100) (addComponent self.okNewProfileJButton))))) (addContainerGap 35 32767)))))
    (newProfileJDialogLayout.setVerticalGroup (. (newProfileJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (newProfileJDialogLayout.createSequentialGroup) (addGap 10 10 10) (addComponent self.newProfileNameJLabel) (addGap 16 16 16) (addComponent self.newProfileNameJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) (addGap 20 20 20) (addComponent self.okNewProfileJButton)))))
    (self.setLayout (GridLayout 1 0))
    (self.setMinimumSize (Dimension 400 300))
    (self.setPreferredSize (Dimension 700 700))
    (self.genericJTabbedPane.setToolTipText self.stringUtil.EMPTY_STRING)
    (self.genericJTabbedPane.setMinimumSize (Dimension 800 600))
    (self.genericProfilesJPanel.setMinimumSize (Dimension 400 300))
    (self.genericProfilesJPanel.setPreferredSize (Dimension 0 0))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN68802 [ListSelectionListener]
      (defn valueChanged [self #^ ListSelectionEvent evt]
        (. (if (hasattr self "genericProfilesJListValueChanged") self _java_listener_owner) (genericProfilesJListValueChanged evt))
        None))
    (self.genericProfilesJList.addListSelectionListener (_JavaListenerN68802))
    (self.genericProfilesJScrollPane.setViewportView self.genericProfilesJList)
    (self.newProfileJButton.setText "New")
    (self.newProfileJButton.setToolTipText "Creates a new profile")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN69008 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "newProfileJButtonActionPerformed") self _java_listener_owner) (newProfileJButtonActionPerformed evt))
        None))
    (self.newProfileJButton.addActionListener (_JavaListenerN69008))
    (self.deleteProfileJButton.setText "Delete")
    (self.deleteProfileJButton.setToolTipText "Deletes the selected profile")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN69177 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "deleteProfileJButtonActionPerformed") self _java_listener_owner) (deleteProfileJButtonActionPerformed evt))
        None))
    (self.deleteProfileJButton.addActionListener (_JavaListenerN69177))
    (self.jPanel1.setPreferredSize (Dimension 1000 100))
    (self.screenCaptureJRadioButton.setText "Screen Captures")
    (self.screenCaptureJRadioButton.setToolTipText "Records the screen into memory for logical processing")
    (self.screenCaptureJRadioButton.setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
    (self.screenCaptureJRadioButton.setMargin (Insets 0 0 0 0))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN69513 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "screenCaptureJRadioButtonActionPerformed") self _java_listener_owner) (screenCaptureJRadioButtonActionPerformed evt))
        None))
    (self.screenCaptureJRadioButton.addActionListener (_JavaListenerN69513))
    (self.jLabel1.setText "Profile Options")
    (self.jLabel2.setText "Process From:")
    (self.savedCaptureJRadioButton.setText "Saved Images")
    (self.savedCaptureJRadioButton.setToolTipText "Loads images from files for logical processing.  Usually for debugging your profile actions")
    (self.savedCaptureJRadioButton.setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
    (self.savedCaptureJRadioButton.setMargin (Insets 0 0 0 0))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN69860 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "savedCaptureJRadioButtonActionPerformed") self _java_listener_owner) (savedCaptureJRadioButtonActionPerformed evt))
        None))
    (self.savedCaptureJRadioButton.addActionListener (_JavaListenerN69860))
    (self.captureMotionAnalysisJCheckBox.setText "Motion Analysis")
    (self.captureMotionAnalysisJCheckBox.setToolTipText "Uses image comparison and contraints to locate moving objects")
    (self.captureMotionAnalysisJCheckBox.setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
    (self.captureMotionAnalysisJCheckBox.setMargin (Insets 0 0 0 0))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN70147 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "captureMotionAnalysisJCheckBoxActionPerformed") self _java_listener_owner) (captureMotionAnalysisJCheckBoxActionPerformed evt))
        None))
    (self.captureMotionAnalysisJCheckBox.addActionListener (_JavaListenerN70147))
    (self.captureComparisonJCheckBox.setText "Comparison")
    (self.captureComparisonJCheckBox.setToolTipText "Compares the last two input images for multi image logic")
    (self.captureComparisonJCheckBox.setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
    (self.captureComparisonJCheckBox.setMargin (Insets 0 0 0 0))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN70434 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "captureComparisonJCheckBoxActionPerformed") self _java_listener_owner) (captureComparisonJCheckBoxActionPerformed evt))
        None))
    (self.captureComparisonJCheckBox.addActionListener (_JavaListenerN70434))
    (self.jLabel3.setText "Image Processing:")
    (self.jLabel3.setToolTipText "Turns on/off various extended image processing")
    (setv jPanel1Layout (GroupLayout self.jPanel1))
    (self.jPanel1.setLayout jPanel1Layout)
    (jPanel1Layout.setHorizontalGroup (. (jPanel1Layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (jPanel1Layout.createSequentialGroup) (addGroup (. (jPanel1Layout.createParallelGroup GroupLayout.Alignment.LEADING) (addComponent self.screenCaptureJRadioButton) (addComponent self.jLabel1) (addComponent self.jLabel2) (addComponent self.savedCaptureJRadioButton) (addComponent self.captureMotionAnalysisJCheckBox) (addComponent self.captureComparisonJCheckBox) (addComponent self.jLabel3))) (addContainerGap 22 32767)))))
    (jPanel1Layout.setVerticalGroup (. (jPanel1Layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (jPanel1Layout.createSequentialGroup) (addComponent self.jLabel1) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.jLabel2) (addGap 7 7 7) (addComponent self.screenCaptureJRadioButton) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.savedCaptureJRadioButton) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.jLabel3) (addGap 7 7 7) (addComponent self.captureComparisonJCheckBox) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.captureMotionAnalysisJCheckBox) (addContainerGap 106 32767)))))
    (setv genericProfilesJPanelLayout (GroupLayout self.genericProfilesJPanel))
    (self.genericProfilesJPanel.setLayout genericProfilesJPanelLayout)
    (genericProfilesJPanelLayout.setHorizontalGroup (. (genericProfilesJPanelLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (genericProfilesJPanelLayout.createSequentialGroup) (addGroup (. (genericProfilesJPanelLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (genericProfilesJPanelLayout.createSequentialGroup) (addComponent self.newProfileJButton) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.deleteProfileJButton))) (addGroup (. (genericProfilesJPanelLayout.createSequentialGroup) (addComponent self.genericProfilesJScrollPane GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.jPanel1 GroupLayout.DEFAULT_SIZE 119 32767))))) (addContainerGap)))))
    (genericProfilesJPanelLayout.setVerticalGroup (. (genericProfilesJPanelLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (genericProfilesJPanelLayout.createSequentialGroup) (addGroup (. (genericProfilesJPanelLayout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.newProfileJButton) (addComponent self.deleteProfileJButton))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (genericProfilesJPanelLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addComponent self.jPanel1 GroupLayout.DEFAULT_SIZE 246 32767) (addComponent self.genericProfilesJScrollPane GroupLayout.DEFAULT_SIZE 246 32767)))))))
    (self.genericJTabbedPane.addTab "Profiles" self.genericProfilesJPanel)
    (setv blankGenericProfileActionsJPanelLayout (GroupLayout self.blankGenericProfileActionsJPanel))
    (self.blankGenericProfileActionsJPanel.setLayout blankGenericProfileActionsJPanelLayout)
    (blankGenericProfileActionsJPanelLayout.setHorizontalGroup (. (blankGenericProfileActionsJPanelLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGap 0 395 32767)))
    (blankGenericProfileActionsJPanelLayout.setVerticalGroup (. (blankGenericProfileActionsJPanelLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGap 0 275 32767)))
    (self.genericJTabbedPane.addTab "Actions" self.blankGenericProfileActionsJPanel)
    (self.add self.genericJTabbedPane)
    None)
  (defn savedCaptureJRadioButtonActionPerformed [self #^ ActionEvent evt]
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType [GenericProfileDataWorkerType])
    (try
      (when (java_predicate self.savedCaptureJRadioButton "isSelected")
        (self.logUtil.putF "Selected" self "savedCaptureJRadioButtonActionPerformed")
        (. (self.getSelectedGenericProfile) (add GenericProfileDataWorkerType.SAVED_CAPTURE))
        (. (self.getSelectedGenericProfile) (remove GenericProfileDataWorkerType.SCREEN_CAPTURE))
        (self.screenCaptureJRadioButton.setSelected False)
        (. (self.getGenericProfiles) (save)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "savedCaptureJRadioButtonActionPerformed" e)))
    None)
  (defn screenCaptureJRadioButtonActionPerformed [self #^ ActionEvent evt]
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType [GenericProfileDataWorkerType])
    (try
      (when (java_predicate self.screenCaptureJRadioButton "isSelected")
        (self.logUtil.putF "Selected" self "screenCaptureJRadioButtonActionPerformed")
        (. (self.getSelectedGenericProfile) (add GenericProfileDataWorkerType.SCREEN_CAPTURE))
        (. (self.getSelectedGenericProfile) (remove GenericProfileDataWorkerType.SAVED_CAPTURE))
        (self.savedCaptureJRadioButton.setSelected False)
        (. (self.getGenericProfiles) (save)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "screenCaptureJRadioButtonActionPerformed" e)))
    None)
  (defn captureMotionAnalysisJCheckBoxActionPerformed [self #^ ActionEvent evt]
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType [GenericProfileDataWorkerType])
    (try
      (if (java_predicate self.captureMotionAnalysisJCheckBox "isSelected")
        (. (self.getSelectedGenericProfile) (add GenericProfileDataWorkerType.MOTION))
        (. (self.getSelectedGenericProfile) (remove GenericProfileDataWorkerType.MOTION)))
      (. (self.getGenericProfiles) (save))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "captureComparisonJCheckBoxActionPerformed" e)))
    None)
  (defn captureComparisonJCheckBoxActionPerformed [self #^ ActionEvent evt]
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType [GenericProfileDataWorkerType])
    (try
      (if (java_predicate self.captureComparisonJCheckBox "isSelected")
        (. (self.getSelectedGenericProfile) (add GenericProfileDataWorkerType.COMPARISON))
        (. (self.getSelectedGenericProfile) (remove GenericProfileDataWorkerType.COMPARISON)))
      (. (self.getGenericProfiles) (save))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "captureComparisonJCheckBoxActionPerformed" e)))
    None)
  (defn updateProfileUI [self #^ str profileNameString]
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions [GenericProfileActions])
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel [GenericProfileActionsJPanel])
    (. (self.getBlankGenericProfileActionsJPanel) (removeAll))
    (if (is-not profileNameString None)
      (do
        (setv genericProfileActionsJPanel (GenericProfileActionsJPanel))
        (self.setSelectedGenericProfile (. (self.getGenericProfiles) (get profileNameString)))
        (. (self.getSelectedGenericProfile) (setGenericProfileActions (GenericProfileActions genericProfileActionsJPanel profileNameString)))
        (genericProfileActionsJPanel.setGenericProfileActions (. (self.getSelectedGenericProfile) (getGenericProfileActions)))
        (genericProfileActionsJPanel.selectFirstElement)
        (setv layout (. (self.getBlankGenericProfileActionsJPanel) (getLayout)))
        (layout.setHorizontalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGap 0 395 32767) (addComponent genericProfileActionsJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)))
        (layout.setVerticalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGap 0 256 32767) (addComponent genericProfileActionsJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)))
        (self.updateProfileOptions)
        (self.logUtil.putF "Setting Configuration Profile JPanel" self "updateProfileUI"))
      (self.logUtil.putF "Null Configuration Profile" self "updateProfileUI"))
    None)
  (defn selectFirstElement [self]
    (self.genericProfilesJList.setModel (. (self.getGenericProfiles) (getDefaultListModelHelper) (getListModel)))
    (when (> (. (self.genericProfilesJList.getModel) (getSize)) 0)
      (self.genericProfilesJList.setSelectedValue (. (self.genericProfilesJList.getModel) (getElementAt 0)) True)
      (self.updateProfileUI (. (self.genericProfilesJList.getModel) (getElementAt 0))))
    None)
  (defn updateProfileOptions [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile [GenericProfile])
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType [GenericProfileDataWorkerType])
    (self.logUtil.putF self.commonStrings.START self "updateProfileOptions")
    (setv genericProfile (self.getSelectedGenericProfile))
    (setv vector (genericProfile.getGenericProfileDataWorkerTypeVector))
    (self.screenCaptureJRadioButton.setSelected False)
    (self.savedCaptureJRadioButton.setSelected False)
    (self.captureComparisonJCheckBox.setSelected False)
    (self.captureMotionAnalysisJCheckBox.setSelected False)
    (setv size (vector.size))
    (for [index (range 0 size)]
      (setv genericProfileDataWorkerType (vector.get index))
      (self.logUtil.putF (+ (if (is-not (setx _js (genericProfile.getName)) None) _js "null") " has GenericProfileDataWorkerType: " (if (is-not (setx _js (str genericProfileDataWorkerType)) None) _js "null")) self "updateProfileOptions")
      (cond
        (is genericProfileDataWorkerType GenericProfileDataWorkerType.SCREEN_CAPTURE)
          (do
            (self.logUtil.putF "Screen Capture Selected" self "updateProfileOptions")
            (self.screenCaptureJRadioButton.setSelected True))
        (is genericProfileDataWorkerType GenericProfileDataWorkerType.SAVED_CAPTURE)
          (do
            (self.logUtil.putF "Saved Capture Selected" self "updateProfileOptions")
            (self.savedCaptureJRadioButton.setSelected True))
        (is genericProfileDataWorkerType GenericProfileDataWorkerType.COMPARISON)
          (do
            (self.logUtil.putF "Checking Comparison Box" self "updateProfileOptions")
            (self.captureComparisonJCheckBox.setSelected True))
        (is genericProfileDataWorkerType GenericProfileDataWorkerType.MOTION)
          (do
            (self.logUtil.putF "Checking Motion Box" self "updateProfileOptions")
            (self.captureMotionAnalysisJCheckBox.setSelected True))))
    (when (and (not (java_predicate self.screenCaptureJRadioButton "isSelected")) (not (java_predicate self.savedCaptureJRadioButton "isSelected")))
      (self.screenCaptureJRadioButton.setSelected True)
      (. (self.getSelectedGenericProfile) (add GenericProfileDataWorkerType.SCREEN_CAPTURE)))
    (self.logUtil.putF self.commonStrings.END self "updateProfileOptions")
    None)
  (defn getBlankGenericProfileActionsJPanel [self]
    (return self.blankGenericProfileActionsJPanel))
  (defn setBlankGenericProfileActionsJPanel [self #^ JPanel blankGenericProfileActionsJPanel]
    (setv self.blankGenericProfileActionsJPanel blankGenericProfileActionsJPanel)
    None)
  (defn getGenericProfiles [self]
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles [GenericProfiles])
    (return self.genericProfiles))
  (defn setGenericProfiles [self #^ GenericProfiles genericProfiles]
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles [GenericProfiles])
    (setv self.genericProfiles genericProfiles)
    None)
  (defn getSelectedGenericProfile [self]
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile [GenericProfile])
    (return self.selectedGenericProfile))
  (defn setSelectedGenericProfile [self #^ GenericProfile selectedGenericProfile]
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile [GenericProfile])
    (setv self.selectedGenericProfile selectedGenericProfile)
    None)
  (defn genericProfilesJListValueChanged [self #^ ListSelectionEvent evt]
    (try
      (setv profileNameString (self.genericProfilesJList.getSelectedValue))
      (self.updateProfileUI profileNameString)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "genericProfilesJListValueChanged" e)))
    None)
  (defn deleteProfileJButtonActionPerformed [self #^ ActionEvent evt]
    (try
      (setv anyType (self.genericProfilesJList.getSelectedValues))
      (for [index (range 0 (len anyType))]
        (setv nextSelectedValueString (get anyType index))
        (. (self.getGenericProfiles) (remove nextSelectedValueString)))
      (self.selectFirstElement)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "deleteProfileJButtonActionPerformed" e)))
    None)
  (defn okNewProfileJButtonActionPerformed [self #^ ActionEvent evt]
    (try
      (setv newProfileName (self.newProfileNameJTextField.getText))
      (. (self.getGenericProfiles) (add newProfileName))
      (self.genericProfilesJList.setModel (. (self.getGenericProfiles) (getDefaultListModelHelper) (getListModel)))
      (self.genericProfilesJList.setSelectedValue newProfileName True)
      (self.newProfileJDialog.setVisible False)
      (self.updateProfileUI newProfileName)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "okNewProfileJButtonActionPerformed" e)))
    None)
  (defn newProfileJButtonActionPerformed [self #^ ActionEvent evt]
    (self.newProfileJDialog.setVisible True)
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile import GenericProfile
; from org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType import GenericProfileDataWorkerType
; from org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles import GenericProfiles
; from org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions import GenericProfileActions
; from org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel import GenericProfileActionsJPanel
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from java.awt.Dimension import Dimension
; from java.awt.GridLayout import GridLayout
; from java.awt.Insets import Insets
; from java.awt.event.ActionEvent import ActionEvent
; from java.awt.event.ActionListener import ActionListener
; from javax.swing.BorderFactory import BorderFactory
; from javax.swing.ButtonGroup import ButtonGroup
; from javax.swing.GroupLayout import GroupLayout
; from javax.swing.JButton import JButton
; from javax.swing.JCheckBox import JCheckBox
; from javax.swing.JDialog import JDialog
; from javax.swing.JLabel import JLabel
; from javax.swing.JList import JList
; from javax.swing.JRadioButton import JRadioButton
; from javax.swing.JScrollPane import JScrollPane
; from javax.swing.JTabbedPane import JTabbedPane
; from javax.swing.JTextField import JTextField
; from javax.swing.LayoutStyle import LayoutStyle
; from javax.swing.event.ListSelectionEvent import ListSelectionEvent
; from javax.swing.event.ListSelectionListener import ListSelectionListener

