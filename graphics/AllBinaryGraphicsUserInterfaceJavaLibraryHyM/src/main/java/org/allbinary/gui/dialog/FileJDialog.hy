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
; from javax.swing.JDialog import JDialog
(defclass [java_inherited_overloads] FileJDialog [JDialog]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "finishedListenerInterface" None))
    (. (vars self) (setdefault "jFileChooser1" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "finishedListenerInterface" (vars self))
      (setv self.finishedListenerInterface None))
    (when (not-in "jFileChooser1" (vars self))
      (setv self.jFileChooser1 None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 2)
        (__class__._constructor2 self #* args))
    None)
  (defn _constructor0 [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.initComponents)
    (. (self.getJFileChooser1) (setMultiSelectionEnabled True))
    None)
  (defn _constructor2 [self parent modal]
    (__class__._java_defaults self)
    (. (super) (__init__ parent modal))
    (__class__._init_fields self)
    (self.initComponents)
    (. (self.getJFileChooser1) (setMultiSelectionEnabled True))
    None)
  (defn addFinishedListener [self finishedListenerInterface]
    (setv self.finishedListenerInterface finishedListenerInterface)
    None)
  (defn initComponents [self]
    (setv self.jFileChooser1 (JFileChooser))
    (self.setDefaultCloseOperation WindowConstants.DISPOSE_ON_CLOSE)
    (setv _java_listener_owner self)
    (defclass _JavaListenerN66294 [ActionListener]
      (defn actionPerformed [self evt]
        (. (if (hasattr self "jFileChooser1ActionPerformed") self _java_listener_owner) (jFileChooser1ActionPerformed evt))
        None))
    (self.jFileChooser1.addActionListener (_JavaListenerN66294))
    (setv layout (GroupLayout (self.getContentPane)))
    (. (self.getContentPane) (setLayout layout))
    (layout.setHorizontalGroup (. (layout.createParallelGroup (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout LEADING)) (add (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout TRAILING) (. (layout.createSequentialGroup) (addContainerGap (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout DEFAULT_SIZE) Short.MAX_VALUE) (add self.jFileChooser1 (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout PREFERRED_SIZE) (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout DEFAULT_SIZE) (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout PREFERRED_SIZE)) (addContainerGap)))))
    (layout.setVerticalGroup (. (layout.createParallelGroup (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout LEADING)) (add (. (layout.createSequentialGroup) (addContainerGap) (add self.jFileChooser1 (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout PREFERRED_SIZE) 357 (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout PREFERRED_SIZE)) (addContainerGap (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout DEFAULT_SIZE) Short.MAX_VALUE)))))
    (self.pack)
    None)
  (defn jFileChooser1ActionPerformed [self evt]
    (import java.io.File [File])
    (self.logUtil.putF (+ "Starting Action Command: " (str (evt.getActionCommand))) self "ActionPerformed")
    (setv files (. (self.getJFileChooser1) (getSelectedFiles)))
    (when (= (evt.getActionCommand) (. (self.getJFileChooser1) CANCEL_SELECTION))
      (self.setVisible False))
    (when (= (evt.getActionCommand) (. (self.getJFileChooser1) APPROVE_SELECTION))
      (when (and (is-not files None) (> (len files) 0))
        (self.finishedListenerInterface.onFiles files)))
    None)
  (defn [staticmethod] main [args]
    (import org.allbinary.thread.ARunnable [ARunnable])
    (defclass _JavaListenerN67615 [ARunnable]
      (defn run [self]
        (. (FileJDialog (JFrame) True) (setVisible True))
        None))
    (EventQueue.invokeLater (_JavaListenerN67615))
    None)
  (defn getJFileChooser1 [self]
    (return self.jFileChooser1))
  (defn setJFileChooser1 [self jFileChooser1]
    (setv self.jFileChooser1 jFileChooser1)
    None))

; from org.allbinary.thread.ARunnable import ARunnable
; from java.io.File import File
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from java.awt.EventQueue import EventQueue
; from java.awt.Frame import Frame
; from java.awt.event.ActionEvent import ActionEvent
; from java.awt.event.ActionListener import ActionListener
; from javax.swing.JFileChooser import JFileChooser
; from javax.swing.JFrame import JFrame
; from javax.swing.WindowConstants import WindowConstants

