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
; from javax.swing.JPanel import JPanel
(defclass [java_inherited_overloads] ColorAtActionScriptConditionJPanel [JPanel]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "colorAtActionScriptConditionInterface" None))
    (. (vars self) (setdefault "blueJLabel" None))
    (. (vars self) (setdefault "colorAtActionJButton" None))
    (. (vars self) (setdefault "colorAtActionJDialog" None))
    (. (vars self) (setdefault "colorAtXJTextField" None))
    (. (vars self) (setdefault "colorAtYJTextField" None))
    (. (vars self) (setdefault "colorRangeJLabel" None))
    (. (vars self) (setdefault "greenJLabel" None))
    (. (vars self) (setdefault "jLabel1" None))
    (. (vars self) (setdefault "locationJLabel" None))
    (. (vars self) (setdefault "maxBlueJTextField" None))
    (. (vars self) (setdefault "maxGreenJTextField" None))
    (. (vars self) (setdefault "maxJLabel" None))
    (. (vars self) (setdefault "maxRedJTextField" None))
    (. (vars self) (setdefault "minBlueJTextField" None))
    (. (vars self) (setdefault "minGreenJTextField" None))
    (. (vars self) (setdefault "minJLabel" None))
    (. (vars self) (setdefault "minRedJTextField" None))
    (. (vars self) (setdefault "okJButton" None))
    (. (vars self) (setdefault "redJLabel" None))
    (. (vars self) (setdefault "titleJLabel" None))
    (. (vars self) (setdefault "xJLabel" None))
    (. (vars self) (setdefault "yJLabel" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "colorAtActionScriptConditionInterface" (vars self))
      (setv self.colorAtActionScriptConditionInterface None))
    (when (not-in "blueJLabel" (vars self))
      (setv self.blueJLabel None))
    (when (not-in "colorAtActionJButton" (vars self))
      (setv self.colorAtActionJButton None))
    (when (not-in "colorAtActionJDialog" (vars self))
      (setv self.colorAtActionJDialog None))
    (when (not-in "colorAtXJTextField" (vars self))
      (setv self.colorAtXJTextField None))
    (when (not-in "colorAtYJTextField" (vars self))
      (setv self.colorAtYJTextField None))
    (when (not-in "colorRangeJLabel" (vars self))
      (setv self.colorRangeJLabel None))
    (when (not-in "greenJLabel" (vars self))
      (setv self.greenJLabel None))
    (when (not-in "jLabel1" (vars self))
      (setv self.jLabel1 None))
    (when (not-in "locationJLabel" (vars self))
      (setv self.locationJLabel None))
    (when (not-in "maxBlueJTextField" (vars self))
      (setv self.maxBlueJTextField None))
    (when (not-in "maxGreenJTextField" (vars self))
      (setv self.maxGreenJTextField None))
    (when (not-in "maxJLabel" (vars self))
      (setv self.maxJLabel None))
    (when (not-in "maxRedJTextField" (vars self))
      (setv self.maxRedJTextField None))
    (when (not-in "minBlueJTextField" (vars self))
      (setv self.minBlueJTextField None))
    (when (not-in "minGreenJTextField" (vars self))
      (setv self.minGreenJTextField None))
    (when (not-in "minJLabel" (vars self))
      (setv self.minJLabel None))
    (when (not-in "minRedJTextField" (vars self))
      (setv self.minRedJTextField None))
    (when (not-in "okJButton" (vars self))
      (setv self.okJButton None))
    (when (not-in "redJLabel" (vars self))
      (setv self.redJLabel None))
    (when (not-in "titleJLabel" (vars self))
      (setv self.titleJLabel None))
    (when (not-in "xJLabel" (vars self))
      (setv self.xJLabel None))
    (when (not-in "yJLabel" (vars self))
      (setv self.yJLabel None))
    None)
  (defn __init__ [self colorAtActionScriptConditionInterface]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (self.initComponents)
    (setv self.colorAtActionScriptConditionInterface colorAtActionScriptConditionInterface)
    (self.set)
    None)
  (defn set [self]
    (import org.allbinary.media.image.analysis.ColorRangeInterface [ColorRangeInterface])
    (setv colorRangeInterface (self.colorAtActionScriptConditionInterface.getColorRangeInterface))
    (. (self.getMinRedJTextField) (setText (str (colorRangeInterface.getMinRed))))
    (. (self.getMaxRedJTextField) (setText (str (colorRangeInterface.getMaxRed))))
    (. (self.getMinGreenJTextField) (setText (str (colorRangeInterface.getMinGreen))))
    (. (self.getMaxGreenJTextField) (setText (str (colorRangeInterface.getMaxGreen))))
    (. (self.getMinBlueJTextField) (setText (str (colorRangeInterface.getMinBlue))))
    (. (self.getMaxBlueJTextField) (setText (str (colorRangeInterface.getMaxBlue))))
    (. (self.getColorAtXJTextField) (setText (str (. (self.colorAtActionScriptConditionInterface.getPoint) x))))
    (. (self.getColorAtYJTextField) (setText (str (. (self.colorAtActionScriptConditionInterface.getPoint) y))))
    (self.colorAtActionScriptConditionInterface.log)
    None)
  (defn update [self]
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.media.image.analysis.ColorRangeInterface [ColorRangeInterface])
    (setv colorRangeInterface (self.colorAtActionScriptConditionInterface.getColorRangeInterface))
    (colorRangeInterface.setMinRed (int (str (. (self.getMinRedJTextField) (getText)))))
    (colorRangeInterface.setMaxRed (int (str (. (self.getMaxRedJTextField) (getText)))))
    (colorRangeInterface.setMinGreen (int (str (. (self.getMinGreenJTextField) (getText)))))
    (colorRangeInterface.setMaxGreen (int (str (. (self.getMaxGreenJTextField) (getText)))))
    (colorRangeInterface.setMinBlue (int (str (. (self.getMinBlueJTextField) (getText)))))
    (colorRangeInterface.setMaxBlue (int (str (. (self.getMaxBlueJTextField) (getText)))))
    (setv xString (. (self.getColorAtXJTextField) (getText)))
    (when (and (not (. (StringValidationUtil.getInstance) (isEmpty xString))) (. (StringValidationUtil.getInstance) (isNumber xString)))
      (setv (. (self.colorAtActionScriptConditionInterface.getPoint) x) (int xString)))
    (setv yString (. (self.getColorAtYJTextField) (getText)))
    (when (and (not (. (StringValidationUtil.getInstance) (isEmpty yString))) (. (StringValidationUtil.getInstance) (isNumber yString)))
      (setv (. (self.colorAtActionScriptConditionInterface.getPoint) y) (int xString)))
    (self.colorAtActionScriptConditionInterface.log)
    None)
  (defn getColorAtXJTextField [self]
    (return self.colorAtXJTextField))
  (defn setColorAtXJTextField [self colorAtXJTextField]
    (setv self.colorAtXJTextField colorAtXJTextField)
    None)
  (defn getColorAtYJTextField [self]
    (return self.colorAtYJTextField))
  (defn setColorAtYJTextField [self colorAtYJTextField]
    (setv self.colorAtYJTextField colorAtYJTextField)
    None)
  (defn getMaxBlueJTextField [self]
    (return self.maxBlueJTextField))
  (defn setMaxBlueJTextField [self maxBlueJTextField]
    (setv self.maxBlueJTextField maxBlueJTextField)
    None)
  (defn getMaxGreenJTextField [self]
    (return self.maxGreenJTextField))
  (defn setMaxGreenJTextField [self maxGreenJTextField]
    (setv self.maxGreenJTextField maxGreenJTextField)
    None)
  (defn getMaxRedJTextField [self]
    (return self.maxRedJTextField))
  (defn setMaxRedJTextField [self maxRedJTextField]
    (setv self.maxRedJTextField maxRedJTextField)
    None)
  (defn getMinBlueJTextField [self]
    (return self.minBlueJTextField))
  (defn setMinBlueJTextField [self minBlueJTextField]
    (setv self.minBlueJTextField minBlueJTextField)
    None)
  (defn getMinGreenJTextField [self]
    (return self.minGreenJTextField))
  (defn setMinGreenJTextField [self minGreenJTextField]
    (setv self.minGreenJTextField minGreenJTextField)
    None)
  (defn getMinRedJTextField [self]
    (return self.minRedJTextField))
  (defn setMinRedJTextField [self minRedJTextField]
    (setv self.minRedJTextField minRedJTextField)
    None)
  (defn getYJLabel [self]
    (return self.yJLabel))
  (defn setYJLabel [self yJLabel]
    (setv self.yJLabel yJLabel)
    None)
  (defn getColorAtActionJDialog [self]
    (return self.colorAtActionJDialog))
  (defn setColorAtActionJDialog [self colorAtActionJDialog]
    (setv self.colorAtActionJDialog colorAtActionJDialog)
    None)
  (defn initComponents [self]
    (setv self.colorAtActionJDialog (JDialog))
    (setv self.titleJLabel (JLabel))
    (setv self.locationJLabel (JLabel))
    (setv self.colorAtXJTextField (JTextField))
    (setv self.xJLabel (JLabel))
    (setv self.yJLabel (JLabel))
    (setv self.colorAtYJTextField (JTextField))
    (setv self.colorRangeJLabel (JLabel))
    (setv self.redJLabel (JLabel))
    (setv self.minJLabel (JLabel))
    (setv self.maxJLabel (JLabel))
    (setv self.greenJLabel (JLabel))
    (setv self.blueJLabel (JLabel))
    (setv self.minRedJTextField (JTextField))
    (setv self.maxRedJTextField (JTextField))
    (setv self.maxGreenJTextField (JTextField))
    (setv self.minBlueJTextField (JTextField))
    (setv self.maxBlueJTextField (JTextField))
    (setv self.okJButton (JButton))
    (setv self.minGreenJTextField (JTextField))
    (setv self.colorAtActionJButton (JButton))
    (setv self.jLabel1 (JLabel))
    (self.colorAtActionJDialog.setMinimumSize (Dimension 350 250))
    (self.titleJLabel.setText "              Color At Action Options            ")
    (self.locationJLabel.setText "Location:")
    (self.xJLabel.setText "X:")
    (self.yJLabel.setText "Y:")
    (self.colorRangeJLabel.setText "Color Range")
    (self.redJLabel.setText "Red:")
    (self.minJLabel.setText "Minimum")
    (self.maxJLabel.setText "Maximum")
    (self.greenJLabel.setText "Green:")
    (self.blueJLabel.setText "Blue:")
    (self.okJButton.setText "OK")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN70055 [ActionListener]
      (defn actionPerformed [self evt]
        (. (if (hasattr self "okJButtonActionPerformed") self _java_listener_owner) (okJButtonActionPerformed evt))
        None))
    (self.okJButton.addActionListener (_JavaListenerN70055))
    (setv colorAtActionJDialogLayout (GroupLayout (self.colorAtActionJDialog.getContentPane)))
    (. (self.colorAtActionJDialog.getContentPane) (setLayout colorAtActionJDialogLayout))
    (colorAtActionJDialogLayout.setHorizontalGroup (. (colorAtActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (colorAtActionJDialogLayout.createSequentialGroup) (addContainerGap) (addGroup (. (colorAtActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (colorAtActionJDialogLayout.createSequentialGroup) (addGroup (. (colorAtActionJDialogLayout.createParallelGroup GroupLayout.Alignment.TRAILING) (addComponent self.okJButton) (addGroup (. (colorAtActionJDialogLayout.createSequentialGroup) (addGroup (. (colorAtActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING False) (addGroup (. (colorAtActionJDialogLayout.createSequentialGroup) (addGroup (. (colorAtActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addComponent self.blueJLabel) (addComponent self.greenJLabel) (addComponent self.redJLabel) (addComponent self.colorRangeJLabel))) (addGap 29 29 29))) (addGroup GroupLayout.Alignment.TRAILING (. (colorAtActionJDialogLayout.createSequentialGroup) (addComponent self.locationJLabel) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED GroupLayout.DEFAULT_SIZE Short.MAX_VALUE) (addComponent self.xJLabel) (addGap 18 18 18))))) (addGroup (. (colorAtActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addComponent self.minBlueJTextField GroupLayout.DEFAULT_SIZE 40 Short.MAX_VALUE) (addComponent self.minGreenJTextField GroupLayout.DEFAULT_SIZE 40 Short.MAX_VALUE) (addComponent self.minJLabel GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE Short.MAX_VALUE) (addComponent self.minRedJTextField GroupLayout.DEFAULT_SIZE 40 Short.MAX_VALUE) (addComponent self.colorAtXJTextField GroupLayout.DEFAULT_SIZE 40 Short.MAX_VALUE))) (addGap 16 16 16))))) (addGap 6 6 6) (addComponent self.yJLabel) (addGap 24 24 24) (addGroup (. (colorAtActionJDialogLayout.createParallelGroup GroupLayout.Alignment.TRAILING) (addComponent self.maxJLabel GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE Short.MAX_VALUE) (addGroup GroupLayout.Alignment.LEADING (. (colorAtActionJDialogLayout.createSequentialGroup) (addGap 1 1 1) (addGroup (. (colorAtActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING False) (addComponent self.maxBlueJTextField GroupLayout.Alignment.TRAILING) (addComponent self.maxRedJTextField GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 43 Short.MAX_VALUE) (addComponent self.maxGreenJTextField GroupLayout.Alignment.TRAILING GroupLayout.PREFERRED_SIZE 43 GroupLayout.PREFERRED_SIZE))))) (addComponent self.colorAtYJTextField GroupLayout.Alignment.LEADING GroupLayout.DEFAULT_SIZE 44 Short.MAX_VALUE))) (addGap 22 22 22))) (addGroup GroupLayout.Alignment.TRAILING (. (colorAtActionJDialogLayout.createSequentialGroup) (addComponent self.titleJLabel) (addGap 33 33 33)))))))))
    (colorAtActionJDialogLayout.setVerticalGroup (. (colorAtActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (colorAtActionJDialogLayout.createSequentialGroup) (addContainerGap) (addComponent self.titleJLabel) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (colorAtActionJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (colorAtActionJDialogLayout.createSequentialGroup) (addGap 15 15 15) (addGroup (. (colorAtActionJDialogLayout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.xJLabel) (addComponent self.locationJLabel) (addComponent self.colorAtXJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) (addComponent self.yJLabel))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (colorAtActionJDialogLayout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.minJLabel) (addComponent self.colorRangeJLabel))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (colorAtActionJDialogLayout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.minRedJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) (addComponent self.redJLabel))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (colorAtActionJDialogLayout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.greenJLabel) (addComponent self.minGreenJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (colorAtActionJDialogLayout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.blueJLabel) (addComponent self.minBlueJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED 17 Short.MAX_VALUE) (addComponent self.okJButton))) (addGroup (. (colorAtActionJDialogLayout.createSequentialGroup) (addGap 14 14 14) (addComponent self.colorAtYJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.maxJLabel) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.maxRedJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.maxGreenJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.maxBlueJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE))))) (addContainerGap)))))
    (self.setPreferredSize (Dimension 100 0))
    (self.colorAtActionJButton.setText "Edit")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN73808 [ActionListener]
      (defn actionPerformed [self evt]
        (. (if (hasattr self "colorAtActionJButtonActionPerformed") self _java_listener_owner) (colorAtActionJButtonActionPerformed evt))
        None))
    (self.colorAtActionJButton.addActionListener (_JavaListenerN73808))
    (self.jLabel1.setText "Color At:")
    (setv layout (GroupLayout self))
    (self.setLayout layout)
    (layout.setHorizontalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createSequentialGroup) (addComponent self.jLabel1) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED 15 Short.MAX_VALUE) (addComponent self.colorAtActionJButton)))))
    (layout.setVerticalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.jLabel1) (addComponent self.colorAtActionJButton)))))
    None)
  (defn okJButtonActionPerformed [self evt]
    (self.update)
    (. (self.getColorAtActionJDialog) (setVisible False))
    None)
  (defn colorAtActionJButtonActionPerformed [self evt]
    (. (self.getColorAtActionJDialog) (setVisible True))
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.media.image.analysis.ColorRangeInterface import ColorRangeInterface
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

