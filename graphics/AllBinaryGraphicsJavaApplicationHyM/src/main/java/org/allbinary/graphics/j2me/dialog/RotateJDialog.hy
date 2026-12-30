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
; package org.allbinary.graphics.j2me.dialog
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import sys)
; from javax.swing.JDialog import JDialog
(defclass [java_inherited_overloads] RotateJDialog [JDialog]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "hashMap" None))
    (. (vars self) (setdefault "angleIncrementJTextField" None))
    (. (vars self) (setdefault "jButton1" None))
    (. (vars self) (setdefault "jLabel1" None))
    (. (vars self) (setdefault "jLabel2" None))
    (. (vars self) (setdefault "jPanel1" None))
    (. (vars self) (setdefault "totalRotationJTextField" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.hashMap (. (StdUtil.getInstance) (createHashMap)))
    (when (not-in "angleIncrementJTextField" (vars self))
      (setv self.angleIncrementJTextField None))
    (when (not-in "jButton1" (vars self))
      (setv self.jButton1 None))
    (when (not-in "jLabel1" (vars self))
      (setv self.jLabel1 None))
    (when (not-in "jLabel2" (vars self))
      (setv self.jLabel2 None))
    (when (not-in "jPanel1" (vars self))
      (setv self.jPanel1 None))
    (when (not-in "totalRotationJTextField" (vars self))
      (setv self.totalRotationJTextField None))
    None)
  (defn __init__ [self #^ Frame parent #^ bool modal]
    (__class__._java_defaults self)
    (. (super) (__init__ parent modal))
    (__class__._init_fields self)
    (self.initComponents)
    None)
  (defn initComponents [self]
    (setv self.angleIncrementJTextField (JTextField))
    (setv self.jLabel1 (JLabel))
    (setv self.totalRotationJTextField (JTextField))
    (setv self.jLabel2 (JLabel))
    (setv self.jPanel1 (JPanel))
    (setv self.jButton1 (JButton))
    (self.setDefaultCloseOperation WindowConstants.DISPOSE_ON_CLOSE)
    (self.angleIncrementJTextField.setText "36")
    (self.jLabel1.setText "Angle Increment:")
    (self.totalRotationJTextField.setText "360")
    (self.jLabel2.setText "Total Angular Rotation:")
    (self.jButton1.setText "OK")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN66686 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "jButton1ActionPerformed") self _java_listener_owner) (jButton1ActionPerformed evt))
        None))
    (self.jButton1.addActionListener (_JavaListenerN66686))
    (setv jPanel1Layout (GroupLayout self.jPanel1))
    (self.jPanel1.setLayout jPanel1Layout)
    (jPanel1Layout.setHorizontalGroup (. (jPanel1Layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (jPanel1Layout.createSequentialGroup) (addGap 62 62 62) (addComponent self.jButton1) (addContainerGap 62 32767)))))
    (jPanel1Layout.setVerticalGroup (. (jPanel1Layout.createParallelGroup GroupLayout.Alignment.LEADING) (addComponent self.jButton1)))
    (setv layout (GroupLayout (self.getContentPane)))
    (. (self.getContentPane) (setLayout layout))
    (layout.setHorizontalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createSequentialGroup) (addContainerGap) (addGroup (. (layout.createParallelGroup GroupLayout.Alignment.TRAILING) (addComponent self.jLabel1) (addComponent self.jLabel2))) (addPreferredGap LayoutStyle.ComponentPlacement.UNRELATED) (addGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addComponent self.totalRotationJTextField GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 31 32767) (addComponent self.angleIncrementJTextField GroupLayout.Alignment.TRAILING GroupLayout.PREFERRED_SIZE 31 GroupLayout.PREFERRED_SIZE))) (addContainerGap))) (addComponent self.jPanel1 GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE 32767)))
    (layout.setVerticalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createSequentialGroup) (addContainerGap) (addGroup (. (layout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.angleIncrementJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) (addComponent self.jLabel1))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED) (addGroup (. (layout.createParallelGroup GroupLayout.Alignment.BASELINE) (addComponent self.totalRotationJTextField GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) (addComponent self.jLabel2))) (addPreferredGap LayoutStyle.ComponentPlacement.RELATED 16 32767) (addComponent self.jPanel1 GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) (addContainerGap)))))
    (self.pack)
    None)
  (defn jButton1ActionPerformed [self #^ ActionEvent evt]
    (import org.allbinary.gui.dialog.HashMapJDialogListenerInterface [HashMapJDialogListenerInterface])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (self.hashMap.put 0 (int (self.angleIncrementJTextField.getText)))
      (self.hashMap.put 1 (int (self.totalRotationJTextField.getText)))
      (. (self.getParent) (onHashMap self.hashMap))
      (self.setVisible False)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.putF commonStrings.EXCEPTION self "jButton1ActionPerformed")))
    None)
  (defn [staticmethod] main [#^ (get list str) args]
    (import org.allbinary.thread.ARunnable [ARunnable])
    (defclass _JavaListenerN68780 [ARunnable]
      (defn run [self]
        (setv dialog (RotateJDialog (JFrame) True))
        (defclass _JavaListenerN68879 [WindowAdapter]
          (defn windowClosing [self #^ WindowEvent e]
            (. (__import__ "java.lang.System" :fromlist ["System"]) System (exit 0))
            None))
        (dialog.addWindowListener (_JavaListenerN68879))
        (dialog.setVisible True)
        None))
    (EventQueue.invokeLater (_JavaListenerN68780))
    None))

; from org.allbinary.thread.ARunnable import ARunnable
; from java.util.HashMap import HashMap
; from org.allbinary.gui.dialog.HashMapJDialogListenerInterface import HashMapJDialogListenerInterface
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from java.awt.EventQueue import EventQueue
; from java.awt.Frame import Frame
; from java.awt.event.ActionEvent import ActionEvent
; from java.awt.event.ActionListener import ActionListener
; from java.awt.event.WindowAdapter import WindowAdapter
; from java.awt.event.WindowEvent import WindowEvent
; from javax.swing.GroupLayout import GroupLayout
; from javax.swing.JButton import JButton
; from javax.swing.JFrame import JFrame
; from javax.swing.JLabel import JLabel
; from javax.swing.JPanel import JPanel
; from javax.swing.JTextField import JTextField
; from javax.swing.LayoutStyle import LayoutStyle
; from javax.swing.WindowConstants import WindowConstants

