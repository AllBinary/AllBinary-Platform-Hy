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
; package org.allbinary.graphics.j2me.workarea.tools.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass MyGraphicItemEventSource []
  (defn _init_fields [self]
    (when (not-in "command" (vars self))
      (setv self.command None))
    (when (not-in "treeNode" (vars self))
      (setv self.treeNode None))
    (setv self.angle 0.0)
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 2)
        (__class__._constructor2 self #* args)
      (= (len args) 3)
        (__class__._constructor3 self #* args))
    None)
  (defn _constructor2 [self #^ str command #^ MutableTreeNode treeNode]
    (__class__._init_fields self)
    (setv self.command command)
    (setv self.treeNode treeNode)
    None)
  (defn _constructor3 [self #^ str command #^ float angle #^ MutableTreeNode treeNode]
    (__class__._init_fields self)
    (setv self.command command)
    (setv self.treeNode treeNode)
    (self.setAngle angle)
    None)
  (defn getCommand [self]
    (return self.command))
  (defn getTreeNode [self]
    (return self.treeNode))
  (defn getAngle [self]
    (return self.angle))
  (defn setAngle [self #^ float angle]
    (setv self.angle angle)
    None))

; from javax.swing.tree.MutableTreeNode import MutableTreeNode

