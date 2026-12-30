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
; package org.allbinary.game.ag.ai
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.ai.BasicAI [BasicAI])
(defclass [java_inherited_overloads] KeyPressesAI [BasicAI]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "on" False))
    (. (vars self) (setdefault "keys" None))
    None)
  (defn _init_fields [self]
    (setv self.on True)
    (when (not-in "keys" (vars self))
      (setv self.keys None))
    None)
  (defn __init__ [self #^ (get ABHashtable #(object object)) hashtable #^ AllBinaryLayer ownerLayerInterface #^ GameInput gameInput]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.util.HashtableUtil [HashtableUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (. (super) (__init__ ownerLayerInterface gameInput))
    (__class__._init_fields self)
    (setv self.keys (* [None] (hashtable.size)))
    (setv objectArray (. (HashtableUtil.getInstance) (getKeysAsArray hashtable)))
    (setv size (len objectArray))
    (for [index (range 0 size)]
      (self.keys.__setitem__ index (hashtable.get (get objectArray index))))
    None)
  (defn processAI [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (when self.on
      (for [index (range 0 (len self.keys))]
        (java_super_call (super) "processKeyAI" (int (get self.keys index)))))
    None)
  (defn toggle [self]
    (if (java_predicate self "isOn")
      (self.setOn False)
      (self.setOn True))
    None)
  (defn disable [self]
    (self.setOn False)
    None)
  (defn enable [self]
    (self.setOn True)
    None)
  (defn setOn [self #^ bool on]
    (setv self.on on)
    None)
  (defn isOn [self]
    (return self.on)))

; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.util.HashtableUtil import HashtableUtil
; from org.allbinary.util.ABHashtable import ABHashtable

