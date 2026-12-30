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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.util.EventObject [EventObject])
(defclass [java_inherited_overloads] MyGraphicItemEvent [EventObject]
  (defn __init__ [self #^ object source]
    (. (super) (__init__ source))
    None)
  (defn getSource [self]
    (return (java_super_call (super) "getSource")))
  (defn toString [self]
    (return (java_super_call (super) "toString")))
  (defn __str__ [self]
    (return (self.toString)))
  (defn getCommand [self]
    (setv myEventSource (self.getSource))
    (return (myEventSource.getCommand)))
  (defn getTreeNode [self]
    (setv myEventSource (self.getSource))
    (return (myEventSource.getTreeNode)))
  (defn getAngle [self]
    (setv myEventSource (self.getSource))
    (return (myEventSource.getAngle))))

; from javax.swing.tree.MutableTreeNode import MutableTreeNode

