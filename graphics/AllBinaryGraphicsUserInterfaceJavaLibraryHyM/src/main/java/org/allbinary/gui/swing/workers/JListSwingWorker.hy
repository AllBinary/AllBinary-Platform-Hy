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
; package org.allbinary.gui.swing.workers
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
; from javax.swing.SwingWorker import SwingWorker
(defclass [java_inherited_overloads] JListSwingWorker [SwingWorker]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "jList" None))
    (. (vars self) (setdefault "listModel" None))
    None)
  (defn _init_fields [self]
    (when (not-in "jList" (vars self))
      (setv self.jList None))
    (when (not-in "listModel" (vars self))
      (setv self.listModel None))
    None)
  (defn __init__ [self jList listModel]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.setJList jList)
    (self.setListModel listModel)
    None)
  (defn doInBackground [self]
    (return None))
  (defn done [self]
    (. (self.getJList) (setModel (self.getListModel)))
    None)
  (defn getJList [self]
    (return self.jList))
  (defn setJList [self jList]
    (setv self.jList jList)
    None)
  (defn getListModel [self]
    (return self.listModel))
  (defn setListModel [self listModel]
    (setv self.listModel listModel)
    None))

; from javax.swing.JList import JList
; from javax.swing.ListModel import ListModel

