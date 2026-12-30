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
; package org.allbinary.graphics.j2me.workarea.properties
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; from javax.swing.JPanel import JPanel
(defclass [java_inherited_overloads] PropertiesJPanel [JPanel]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "rotateJButton" None))
    (. (vars self) (setdefault "copyVerticalJButton" None))
    (. (vars self) (setdefault "leftJButton" None))
    (. (vars self) (setdefault "rotateJPanel" None))
    (. (vars self) (setdefault "angleJTextField" None))
    (. (vars self) (setdefault "workAreaPropertiesJPanel" None))
    (. (vars self) (setdefault "modifierJPanel" None))
    (. (vars self) (setdefault "upJButton" None))
    (. (vars self) (setdefault "jPanel8" None))
    (. (vars self) (setdefault "downJButton" None))
    (. (vars self) (setdefault "jPanel7" None))
    (. (vars self) (setdefault "rightJButton" None))
    (. (vars self) (setdefault "copyHorizontalJButton" None))
    None)
  (defn _init_fields [self]
    (when (not-in "rotateJButton" (vars self))
      (setv self.rotateJButton None))
    (when (not-in "copyVerticalJButton" (vars self))
      (setv self.copyVerticalJButton None))
    (when (not-in "leftJButton" (vars self))
      (setv self.leftJButton None))
    (when (not-in "rotateJPanel" (vars self))
      (setv self.rotateJPanel None))
    (when (not-in "angleJTextField" (vars self))
      (setv self.angleJTextField None))
    (when (not-in "workAreaPropertiesJPanel" (vars self))
      (setv self.workAreaPropertiesJPanel None))
    (when (not-in "modifierJPanel" (vars self))
      (setv self.modifierJPanel None))
    (when (not-in "upJButton" (vars self))
      (setv self.upJButton None))
    (when (not-in "jPanel8" (vars self))
      (setv self.jPanel8 None))
    (when (not-in "downJButton" (vars self))
      (setv self.downJButton None))
    (when (not-in "jPanel7" (vars self))
      (setv self.jPanel7 None))
    (when (not-in "rightJButton" (vars self))
      (setv self.rightJButton None))
    (when (not-in "copyHorizontalJButton" (vars self))
      (setv self.copyHorizontalJButton None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.initComponents)
    None)
  (defn set [self #^ JPanel panel]
    (self.workAreaPropertiesJPanel.add panel)
    (self.repaint)
    None)
  (defn initComponents [self]
    (setv self.workAreaPropertiesJPanel (JPanel))
    (setv self.modifierJPanel (JPanel))
    (setv self.copyVerticalJButton (JButton))
    (setv self.copyHorizontalJButton (JButton))
    (setv self.rotateJPanel (JPanel))
    (setv self.rotateJButton (JButton))
    (setv self.angleJTextField (JTextField))
    (setv self.jPanel7 (JPanel))
    (setv self.upJButton (JButton))
    (setv self.downJButton (JButton))
    (setv self.jPanel8 (JPanel))
    (setv self.leftJButton (JButton))
    (setv self.rightJButton (JButton))
    (self.setLayout (GridLayout 2 1))
    (self.workAreaPropertiesJPanel.setLayout (GridLayout))
    (self.add self.workAreaPropertiesJPanel)
    (self.modifierJPanel.setLayout (GridLayout 6 0))
    (self.copyVerticalJButton.setFont (Font "Dialog" 0 10))
    (self.copyVerticalJButton.setText "Copy Vertical")
    (self.modifierJPanel.add self.copyVerticalJButton)
    (self.copyHorizontalJButton.setFont (Font "Dialog" 0 10))
    (self.copyHorizontalJButton.setText "Copy Horizontal")
    (self.modifierJPanel.add self.copyHorizontalJButton)
    (self.rotateJPanel.setLayout (GridLayout 1 2))
    (self.rotateJButton.setFont (Font "Dialog" 0 10))
    (self.rotateJButton.setText "Rotate")
    (self.rotateJPanel.add self.rotateJButton)
    (self.angleJTextField.setText "Angle")
    (self.rotateJPanel.add self.angleJTextField)
    (self.modifierJPanel.add self.rotateJPanel)
    (self.jPanel7.setLayout (GridLayout 1 2))
    (self.upJButton.setFont (Font "Dialog" 0 10))
    (self.upJButton.setText "Up")
    (self.jPanel7.add self.upJButton)
    (self.downJButton.setFont (Font "Dialog" 0 10))
    (self.downJButton.setText "Down")
    (self.jPanel7.add self.downJButton)
    (self.modifierJPanel.add self.jPanel7)
    (self.jPanel8.setLayout (GridLayout 1 2))
    (self.leftJButton.setFont (Font "Dialog" 0 10))
    (self.leftJButton.setText "Left")
    (self.jPanel8.add self.leftJButton)
    (self.rightJButton.setFont (Font "Dialog" 0 10))
    (self.rightJButton.setText "Right")
    (self.jPanel8.add self.rightJButton)
    (self.modifierJPanel.add self.jPanel8)
    (self.add self.modifierJPanel)
    None))

; from javax.swing import *
; from java.awt.Font import Font
; from java.awt.GridLayout import GridLayout
; from javax.swing.JButton import JButton
; from javax.swing.JTextField import JTextField

