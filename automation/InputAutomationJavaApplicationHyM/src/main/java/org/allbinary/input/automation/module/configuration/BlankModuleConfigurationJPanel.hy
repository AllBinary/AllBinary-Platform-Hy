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
; package org.allbinary.input.automation.module.configuration
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; from javax.swing.JPanel import JPanel
(defclass [java_inherited_overloads] BlankModuleConfigurationJPanel [JPanel]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "jLabel1" None))
    None)
  (defn _init_fields [self]
    (when (not-in "jLabel1" (vars self))
      (setv self.jLabel1 None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.initComponents)
    None)
  (defn initComponents [self]
    (setv self.jLabel1 (JLabel))
    (self.jLabel1.setText "No Configuration Available")
    (setv layout (GroupLayout self))
    (self.setLayout layout)
    (layout.setHorizontalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup GroupLayout.Alignment.TRAILING (. (layout.createSequentialGroup) (addContainerGap 231 32767) (addComponent self.jLabel1) (addGap 225 225 225)))))
    (layout.setVerticalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createSequentialGroup) (addContainerGap) (addComponent self.jLabel1) (addContainerGap 362 32767)))))
    None))

; from javax.swing.GroupLayout import GroupLayout
; from javax.swing.JLabel import JLabel

