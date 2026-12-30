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
(import org.allbinary.game.ag.ai.KeyPressesAI [KeyPressesAI])
(defclass [java_inherited_overloads] MultiKeyPressesAI [KeyPressesAI]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "toggleTimeHelper" None))
    (. (vars self) (setdefault "gameTickTimeDelayHelper" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.time.GameTickTimeDelayHelperFactory [GameTickTimeDelayHelperFactory])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv self.toggleTimeHelper (TimeDelayHelper 600))
    (setv self.gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.getInstance))
    None)
  (defn __init__ [self #^ (get ABHashtable #(object object)) hashtable #^ AllBinaryLayer ownerLayerInterface #^ GameInput gameInput]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (. (super) (__init__ hashtable ownerLayerInterface gameInput))
    (__class__._init_fields self)
    (self.update)
    None)
  (defn processAI [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None)
  (defn update [self]
    (import org.allbinary.game.input.GameInput [GameInput])
    (setv gameInput (self.getGameInput))
    (setv keys self.keys)
    (setv size (len keys))
    (if (java_predicate self "isOn")
      (for [index (range 0 size)]
        (setv key (int (get keys index)))
        (when (!= key (- 1))
          (gameInput.add (self.gameKeyEventFactory.getInstanceForKey self key))))
      (for [index (range 0 size)]
        (setv key (int (get keys index)))
        (when (!= key (- 1))
          (gameInput.addForRemoval (self.gameKeyEventFactory.getInstanceForKey self key)))))
    None)
  (defn toggle [self]
    (when (self.toggleTimeHelper.isTime self.gameTickTimeDelayHelper.startTime)
      (java_super_call (super) "toggle")
      (self.update))
    None)
  (defn disable [self]
    (when (self.toggleTimeHelper.isTime self.gameTickTimeDelayHelper.startTime)
      (java_super_call (super) "disable")
      (self.update))
    None)
  (defn enable [self]
    (when (self.toggleTimeHelper.isTime self.gameTickTimeDelayHelper.startTime)
      (java_super_call (super) "enable")
      (self.update))
    None))

; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
; from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.allbinary.util.ABHashtable import ABHashtable

