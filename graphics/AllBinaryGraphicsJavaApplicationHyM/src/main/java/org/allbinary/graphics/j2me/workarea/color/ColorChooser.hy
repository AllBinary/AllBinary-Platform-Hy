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
; package org.allbinary.graphics.j2me.workarea.color
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
; from javax.swing.JPanel import JPanel
(defclass [java_inherited_overloads] ColorChooser [JPanel]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "jColorChooser1" None))
    None)
  (defn _init_fields [self]
    (when (not-in "jColorChooser1" (vars self))
      (setv self.jColorChooser1 None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.initComponents)
    None)
  (defn initComponents [self]
    (setv self.jColorChooser1 (JColorChooser))
    (self.setLayout (BorderLayout))
    (self.add self.jColorChooser1 BorderLayout.CENTER)
    None))

; from java.awt.BorderLayout import BorderLayout
; from javax.swing.JColorChooser import JColorChooser

