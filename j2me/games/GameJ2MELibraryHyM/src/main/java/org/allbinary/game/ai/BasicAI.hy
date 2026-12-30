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
; package org.allbinary.game.ai
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.ai.ArtificialIntelligence [ArtificialIntelligence])
(import org.allbinary.game.input.GameKeyEventSourceInterface [GameKeyEventSourceInterface])
(defclass [java_inherited_overloads] BasicAI [#* (java_bases ArtificialIntelligence GameKeyEventSourceInterface)]
  (setv #^ int AI_VISITOR None)
  (setv #^ int ID None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "gameKeyEventFactory" None))
    (. (vars self) (setdefault "ownerLayerInterface" None))
    (. (vars self) (setdefault "gameInput" None))
    (. (vars self) (setdefault "lastKey" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.event.GameKeyEventFactory [GameKeyEventFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.gameKeyEventFactory (GameKeyEventFactory.getInstance))
    (when (not-in "ownerLayerInterface" (vars self))
      (setv self.ownerLayerInterface None))
    (when (not-in "gameInput" (vars self))
      (setv self.gameInput None))
    (setv self.lastKey (- 1))
    None)
  (defn __init__ [self #^ AllBinaryLayer ownerLayerInterface #^ GameInput gameInput]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.ownerLayerInterface ownerLayerInterface)
    (setv self.gameInput gameInput)
    None)
  (defn processAI [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn processKeyAI [self #^ int key]
    (when (!= key (- 1))
      (self.gameInput.add (self.gameKeyEventFactory.getInstanceForKey self key)))
    None)
  (defn setLastKey [self #^ int lastKey]
    (setv self.lastKey lastKey)
    None)
  (defn getLastKey [self]
    (return self.lastKey))
  (defn getOwnerLayerInterface [self]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (return self.ownerLayerInterface))
  (defn getGameInput [self]
    (import org.allbinary.game.input.GameInput [GameInput])
    (return self.gameInput))
  (defn getName [self]
    (return (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self)))))
  (defn toString [self]
    (import org.allbinary.game.displayable.canvas.CanvasUtil [CanvasUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (. (CommonSeps.getInstance) NEW_LINE))
    (stringBuffer.append (self.getName))
    (stringBuffer.append " LastKey: ")
    (stringBuffer.append (CanvasUtil.getKeyName (self.getLastKey)))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn getSourceId [self]
    (return 1)))

; from org.allbinary.game.displayable.canvas.CanvasUtil import CanvasUtil
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.game.input.event.GameKeyEventFactory import GameKeyEventFactory
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _BasicAI_AI_VISITOR []
  (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
  (return (. (SmallIntegerSingletonFactory.getInstance) (getAt 2))))

(lazy_static BasicAI "AI_VISITOR" _BasicAI_AI_VISITOR)
(defn _BasicAI_ID []
  (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
  (return (. (SmallIntegerSingletonFactory.getInstance) (getAt 1))))

(lazy_static BasicAI "ID" _BasicAI_ID)

