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
; package org.allbinary.gui.dialog
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; from javax.swing.JDialog import JDialog
(defclass [java_inherited_overloads] BasicTextJDialog [JDialog]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "closeListenerInterface" None))
    (. (vars self) (setdefault "jButton1" None))
    (. (vars self) (setdefault "textJLabel" None))
    None)
  (defn _init_fields [self]
    (when (not-in "closeListenerInterface" (vars self))
      (setv self.closeListenerInterface None))
    (when (not-in "jButton1" (vars self))
      (setv self.jButton1 None))
    (when (not-in "textJLabel" (vars self))
      (setv self.textJLabel None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 3)
        (__class__._constructor3 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor3 [self #^ Frame parent #^ bool modal #^ str text]
    (__class__._java_defaults self)
    (. (super) (__init__ parent modal))
    (__class__._init_fields self)
    (self.initComponents)
    (self.setText text)
    None)
  (defn setText [self #^ str text]
    (self.textJLabel.setText text)
    None)
  (defn addCloseListener [self #^ CloseJDialogListenerInterface closeListenerInterface]
    (setv self.closeListenerInterface closeListenerInterface)
    None)
  (defn _constructor1 [self #^ str text]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.initComponents)
    (self.textJLabel.setText text)
    None)
  (defn initComponents [self]
    (setv self.jButton1 (JButton))
    (setv self.textJLabel (JLabel))
    (self.setDefaultCloseOperation WindowConstants.DISPOSE_ON_CLOSE)
    (self.jButton1.setText "OK")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN66400 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "jButton1ActionPerformed") self _java_listener_owner) (jButton1ActionPerformed evt))
        None))
    (self.jButton1.addActionListener (_JavaListenerN66400))
    (self.textJLabel.setText "No Text Set")
    (setv layout (GroupLayout (self.getContentPane)))
    (. (self.getContentPane) (setLayout layout))
    (layout.setHorizontalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createSequentialGroup) (addGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createSequentialGroup) (addGap 80 80 80) (addComponent self.jButton1))) (addGroup (. (layout.createSequentialGroup) (addContainerGap) (addComponent self.textJLabel GroupLayout.DEFAULT_SIZE 184 32767))))) (addContainerGap)))))
    (layout.setVerticalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (layout.createSequentialGroup) (addGap 20 20 20) (addComponent self.textJLabel GroupLayout.PREFERRED_SIZE 20 GroupLayout.PREFERRED_SIZE) (addGap 30 30 30) (addComponent self.jButton1)))))
    (self.pack)
    None)
  (defn jButton1ActionPerformed [self #^ ActionEvent evt]
    (self.setVisible False)
    (when (is-not self.closeListenerInterface None)
      (self.closeListenerInterface.onClose))
    None)
  (defn [staticmethod] main [#^ (get list str) args]
    (import org.allbinary.thread.ARunnable [ARunnable])
    (defclass _JavaListenerN67327 [ARunnable]
      (defn run [self]
        (. (BasicTextJDialog (JFrame) True "Test") (setVisible True))
        None))
    (EventQueue.invokeLater (_JavaListenerN67327))
    None))

; from org.allbinary.thread.ARunnable import ARunnable
; from java.awt.EventQueue import EventQueue
; from java.awt.Frame import Frame
; from java.awt.event.ActionEvent import ActionEvent
; from java.awt.event.ActionListener import ActionListener
; from javax.swing.GroupLayout import GroupLayout
; from javax.swing.JButton import JButton
; from javax.swing.JFrame import JFrame
; from javax.swing.JLabel import JLabel
; from javax.swing.WindowConstants import WindowConstants

