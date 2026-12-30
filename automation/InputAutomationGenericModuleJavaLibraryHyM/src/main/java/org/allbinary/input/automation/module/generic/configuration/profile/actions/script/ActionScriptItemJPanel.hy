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
; package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; from javax.swing.JPanel import JPanel
(defclass [java_inherited_overloads] ActionScriptItemJPanel [JPanel]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "childActionScriptConditionJPanel" None))
    (. (vars self) (setdefault "newActionScriptConditionJPanel" None))
    (. (vars self) (setdefault "newActionScriptInputJPanel" None))
    (. (vars self) (setdefault "removeJPanel" None))
    (. (vars self) (setdefault "scriptItemJPanel" None))
    None)
  (defn _init_fields [self]
    (when (not-in "childActionScriptConditionJPanel" (vars self))
      (setv self.childActionScriptConditionJPanel None))
    (when (not-in "newActionScriptConditionJPanel" (vars self))
      (setv self.newActionScriptConditionJPanel None))
    (when (not-in "newActionScriptInputJPanel" (vars self))
      (setv self.newActionScriptInputJPanel None))
    (when (not-in "removeJPanel" (vars self))
      (setv self.removeJPanel None))
    (when (not-in "scriptItemJPanel" (vars self))
      (setv self.scriptItemJPanel None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.initComponents)
    None)
  (defn getNewActionScriptInputJPanel [self]
    (return self.newActionScriptInputJPanel))
  (defn setNewActionScriptInputJPanel [self #^ JPanel newActionScriptInputJPanel]
    (setv self.newActionScriptInputJPanel newActionScriptInputJPanel)
    None)
  (defn getRemoveJPanel [self]
    (return self.removeJPanel))
  (defn setRemoveJPanel [self #^ JPanel removeJPanel]
    (setv self.removeJPanel removeJPanel)
    None)
  (defn getScriptItemJPanel [self]
    (return self.scriptItemJPanel))
  (defn setScriptItemJPanel [self #^ JPanel scriptItemJPanel]
    (setv self.scriptItemJPanel scriptItemJPanel)
    None)
  (defn getNewActionScriptConditionJPanel [self]
    (return self.newActionScriptConditionJPanel))
  (defn setNewActionScriptConditionJPanel [self #^ JPanel newActionScriptConditionJPanel]
    (setv self.newActionScriptConditionJPanel newActionScriptConditionJPanel)
    None)
  (defn getChildActionScriptConditionJPanel [self]
    (return self.childActionScriptConditionJPanel))
  (defn setChildActionScriptConditionJPanel [self #^ JPanel childActionScriptConditionJPanel]
    (setv self.childActionScriptConditionJPanel childActionScriptConditionJPanel)
    None)
  (defn initComponents [self]
    (setv self.newActionScriptInputJPanel (JPanel))
    (setv self.childActionScriptConditionJPanel (JPanel))
    (setv self.newActionScriptConditionJPanel (JPanel))
    (setv self.scriptItemJPanel (JPanel))
    (setv self.removeJPanel (JPanel))
    (self.newActionScriptInputJPanel.setLayout (GridLayout 1 0))
    (setv childActionScriptConditionJPanelLayout (GroupLayout self.childActionScriptConditionJPanel))
    (self.childActionScriptConditionJPanel.setLayout childActionScriptConditionJPanelLayout)
    (childActionScriptConditionJPanelLayout.setHorizontalGroup (. (childActionScriptConditionJPanelLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGap 0 229 32767)))
    (childActionScriptConditionJPanelLayout.setVerticalGroup (. (childActionScriptConditionJPanelLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGap 0 8 32767)))
    (self.newActionScriptConditionJPanel.setLayout (GridLayout 1 0))
    (self.scriptItemJPanel.setLayout (GridLayout 1 1))
    (self.removeJPanel.setLayout (GridLayout 1 1))
    (self.removeJPanel.setMinimumSize (Dimension 30 20))
    (setv layout (GroupLayout self))
    (self.setLayout layout)
    (layout.setHorizontalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createSequentialGroup) (addComponent self.scriptItemJPanel GroupLayout.PREFERRED_SIZE 167 GroupLayout.PREFERRED_SIZE) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.removeJPanel GroupLayout.DEFAULT_SIZE 56 32767))) (addComponent self.newActionScriptInputJPanel GroupLayout.DEFAULT_SIZE 229 32767) (addComponent self.newActionScriptConditionJPanel GroupLayout.DEFAULT_SIZE 229 32767) (addComponent self.childActionScriptConditionJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE 32767)))
    (layout.setVerticalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createSequentialGroup) (addGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addComponent self.scriptItemJPanel GroupLayout.DEFAULT_SIZE 31 32767) (addComponent self.removeJPanel GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 31 32767))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.childActionScriptConditionJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.newActionScriptConditionJPanel GroupLayout.PREFERRED_SIZE 28 GroupLayout.PREFERRED_SIZE) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addComponent self.newActionScriptInputJPanel GroupLayout.PREFERRED_SIZE 30 GroupLayout.PREFERRED_SIZE)))))
    None))

; from java.awt.Dimension import Dimension
; from java.awt.GridLayout import GridLayout
; from javax.swing.GroupLayout import GroupLayout
; from javax.swing.LayoutStyle import LayoutStyle

