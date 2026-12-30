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
; package org.allbinary.input.automation.module
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass DefaultListModelHelper []
  (defn _init_fields [self]
    (when (not-in "defaultListModel" (vars self))
      (setv self.defaultListModel None))
    (when (not-in "vector" (vars self))
      (setv self.vector None))
    None)
  (defn __init__ [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
    (setv self.vector (BasicArrayListD))
    (setv self.defaultListModel (DefaultListModel))
    None)
  (defn initDefaultModelList [self]
    (setv self.defaultListModel (DefaultListModel))
    (setv size (self.vector.size))
    (for [index (range 0 size)]
      (setv moduleName (self.vector.get index))
      (self.defaultListModel.addElement moduleName))
    None)
  (defn getListModel [self]
    (return self.defaultListModel))
  (defn add [self #^ str string]
    (self.vector.add string)
    None)
  (defn remove [self #^ str string]
    (self.vector.remove string)
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.swing.DefaultListModel import DefaultListModel
; from javax.swing.ListModel import ListModel
; from org.allbinary.logic.StdUtil import StdUtil

