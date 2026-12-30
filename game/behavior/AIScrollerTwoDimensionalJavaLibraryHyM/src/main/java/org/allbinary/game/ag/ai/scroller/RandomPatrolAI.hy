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
; package org.allbinary.game.ag.ai.scroller
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.ag.ai.scroller.BasePatrolAI [BasePatrolAI])
(defclass [java_inherited_overloads] RandomPatrolAI [BasePatrolAI]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "changedDirection" False))
    None)
  (defn _init_fields [self]
    (setv self.changedDirection True)
    None)
  (defn __init__ [self #^ (get ABHashtable #(object object)) hashtable #^ AllBinaryLayer ownerLayerInterface #^ GameInput gameInput]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (. (super) (__init__ hashtable ownerLayerInterface gameInput))
    (__class__._init_fields self)
    (self.updateRandomDistance)
    None)
  (defn updateRandomDistance [self]
    (import org.allbinary.game.rand.MyRandomFactory [MyRandomFactory])
    (setv self.currentDistance (. (MyRandomFactory.getInstance) (getAbsoluteNextInt (int self.maxDistance))))
    None)
  (defn processAI [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (java_super_call (super) "update")
    (java_super_call (super) "processKeyAI" self.keyDirection)
    (when self.changedDirection
      (java_super_call (super) "processKeyAI" Canvas.KEY_NUM1)
      (self.updateRandomDistance)
      (setv self.changedDirection False))
    None)
  (defn nextDirection [self]
    (java_super_call (super) "nextDirection")
    (setv self.changedDirection True)
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.util.ABHashtable import ABHashtable

