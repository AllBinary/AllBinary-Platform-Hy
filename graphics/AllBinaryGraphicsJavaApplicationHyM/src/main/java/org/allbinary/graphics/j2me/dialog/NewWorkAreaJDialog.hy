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
; from javax.swing.JDialog import JDialog
(defclass [java_inherited_overloads] NewWorkAreaJDialog [JDialog]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "parent" None))
    (. (vars self) (setdefault "dimension" None))
    (. (vars self) (setdefault "xSizeJTextField" None))
    (. (vars self) (setdefault "ySizeJTextField" None))
    (. (vars self) (setdefault "nameJTextField" None))
    None)
  (defn _init_fields [self]
    (when (not-in "parent" (vars self))
      (setv self.parent None))
    (when (not-in "dimension" (vars self))
      (setv self.dimension None))
    (when (not-in "xSizeJTextField" (vars self))
      (setv self.xSizeJTextField None))
    (when (not-in "ySizeJTextField" (vars self))
      (setv self.ySizeJTextField None))
    (when (not-in "nameJTextField" (vars self))
      (setv self.nameJTextField None))
    None)
  (defn __init__ [self #^ MyFrame parent #^ bool modal #^ Dimension dimension #^ str newName]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.j2me.MyFrame [MyFrame])
    (. (super) (__init__ parent modal))
    (__class__._init_fields self)
    (try
      (self.initComponents)
      (setv self.parent parent)
      (setv self.xSizeJTextField (JTextField "12"))
      (setv self.ySizeJTextField (JTextField "12"))
      (setv self.nameJTextField (JTextField newName))
      (setv self.dimension dimension)
      (setv submitButton (JButton "Ok"))
      (setv _java_listener_owner self)
      (defclass _JavaListenerN66406 [ActionListener]
        (defn actionPerformed [self #^ ActionEvent evt]
          (try
            (. (if (hasattr self "disposeNewDialog") self _java_listener_owner) (disposeNewDialog))
            (except [e Exception]
              None))
          None))
      (submitButton.addActionListener (_JavaListenerN66406))
      (self.setSize 150 100)
      (. (self.getContentPane) (setLayout (GridLayout 5 2)))
      (. (self.getContentPane) (add (JLabel "Please enter")))
      (. (self.getContentPane) (add (JLabel " the size.")))
      (. (self.getContentPane) (add (JLabel "Name:")))
      (. (self.getContentPane) (add self.nameJTextField))
      (. (self.getContentPane) (add (JLabel "X: ")))
      (. (self.getContentPane) (add self.xSizeJTextField))
      (. (self.getContentPane) (add (JLabel "Y: ")))
      (. (self.getContentPane) (add self.ySizeJTextField))
      (. (self.getContentPane) (add submitButton))
      (self.show)
      (except [e Exception]
        (raise e)))
    None)
  (defn disposeNewDialog [self]
    (import org.allbinary.graphics.j2me.GraphicsException [GraphicsException])
    (import org.allbinary.graphics.j2me.workarea.WorkAreaJPanel [WorkAreaJPanel])
    (import org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface [WorkAreaJPanelInterface])
    (try
      (setv canvasWidth (int (self.xSizeJTextField.getText)))
      (setv canvasHeight (int (self.ySizeJTextField.getText)))
      (setv newName (self.nameJTextField.getText))
      (when (is newName None)
        (raise (GraphicsException "No Name" self "disposeNewDialog")))
      (setv workAreaJPanel (WorkAreaJPanel newName self.dimension (int canvasWidth) (int canvasHeight)))
      (workAreaJPanel.setLayout (GridLayout 1 1))
      (self.parent.add workAreaJPanel)
      (self.dispose)
      (except [e Exception]
        (raise e)))
    None)
  (defn initComponents [self]
    (setv _java_listener_owner self)
    (defclass _JavaListenerN67645 [WindowAdapter]
      (defn windowClosing [self #^ WindowEvent evt]
        (. (if (hasattr self "closeDialog") self _java_listener_owner) (closeDialog evt))
        None))
    (self.addWindowListener (_JavaListenerN67645))
    (self.pack)
    None)
  (defn closeDialog [self #^ WindowEvent evt]
    (self.setVisible False)
    (self.dispose)
    None)
  (defn [staticmethod] main [#^ (get list str) args]
    (import org.allbinary.graphics.j2me.MyFrame [MyFrame])
    (try
      (. (NewWorkAreaJDialog (MyFrame) True (Dimension 100 100) "testing") (show))
      (except [e Exception]
        None))
    None))

; from java.awt.Dimension import Dimension
; from java.awt.GridLayout import GridLayout
; from java.awt.event.ActionEvent import ActionEvent
; from java.awt.event.ActionListener import ActionListener
; from javax.swing.JTextField import JTextField
; from javax.swing.JButton import JButton
; from javax.swing.JLabel import JLabel
; from org.allbinary.graphics.j2me.GraphicsException import GraphicsException
; from org.allbinary.graphics.j2me.MyFrame import MyFrame
; from org.allbinary.graphics.j2me.workarea.WorkAreaJPanel import WorkAreaJPanel
; from org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface import WorkAreaJPanelInterface
; from java.awt.Frame import Frame
; from java.awt.event.WindowAdapter import WindowAdapter
; from java.awt.event.WindowEvent import WindowEvent

