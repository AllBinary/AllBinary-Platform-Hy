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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
(defclass [java_inherited_overloads] AllBinaryGameLayerManager [AllBinaryLayerManager]
  (setv #^ object NULL_ALLBINARY_LAYER_MANAGER None)
  (setv #^ int ID None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "backgroundBasicColor" None))
    (. (vars self) (setdefault "foregroundBasicColor" None))
    (. (vars self) (setdefault "gameInfo" None))
    (. (vars self) (setdefault "playerGameInputCompositeInterface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.NullPlayerGameInputComposite [NullPlayerGameInputComposite])
    (when (not-in "backgroundBasicColor" (vars self))
      (setv self.backgroundBasicColor None))
    (when (not-in "foregroundBasicColor" (vars self))
      (setv self.foregroundBasicColor None))
    (when (not-in "gameInfo" (vars self))
      (setv self.gameInfo None))
    (setv self.playerGameInputCompositeInterface NullPlayerGameInputComposite.NULL_PLAYER_GAME_INPUT_COMPOSITE)
    None)
  (defn [staticmethod] getNullInstance []
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER (. (NullUtil.getInstance) NULL_OBJECT))
      (setv AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER (AllBinaryGameLayerManager (. (BasicColorFactory.getInstance) BLACK) (. (BasicColorFactory.getInstance) WHITE) GameInfo.NONE)))
    (return AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER))
  (defn __init__ [self #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor #^ GameInfo gameInfo]
    (__class__._java_defaults self)
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.graphics.ItemColorFactory [ItemColorFactory])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.backgroundBasicColor backgroundBasicColor)
    (setv self.foregroundBasicColor foregroundBasicColor)
    (setv itemColorFactory (ItemColorFactory.getInstance))
    (setv itemColorFactory.INVERT_PAINT (int self.backgroundBasicColor))
    (setv itemColorFactory.PAINT (int self.foregroundBasicColor))
    (setv self.gameInfo gameInfo)
    None)
  (defn getLayerManager [self]
    (return self))
  (defn init [self]
    None)
  (defn getBackgroundBasicColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.backgroundBasicColor))
  (defn setBackgroundBasicColor [self #^ BasicColor backgroundBasicColor]
    (import org.allbinary.graphics.ItemColorFactory [ItemColorFactory])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv self.backgroundBasicColor backgroundBasicColor)
    (setattr (setx _jt0 (ItemColorFactory.getInstance)) "INVERT_PAINT" (int self.backgroundBasicColor))
    None)
  (defn getForegroundBasicColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.foregroundBasicColor))
  (defn setForegroundBasicColor [self #^ BasicColor foregroundBasicColor]
    (import org.allbinary.graphics.ItemColorFactory [ItemColorFactory])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv self.foregroundBasicColor foregroundBasicColor)
    (setattr (setx _jt0 (ItemColorFactory.getInstance)) "PAINT" (int self.foregroundBasicColor))
    None)
  (defn getGameInfo [self]
    (import org.allbinary.game.GameInfo [GameInfo])
    (return self.gameInfo))
  (defn setGameInfo [self #^ GameInfo gameInfo]
    (import org.allbinary.game.GameInfo [GameInfo])
    (setv self.gameInfo gameInfo)
    None)
  (defn setLayerProcessorList [self #^ BasicArrayList list_]
    (import org.allbinary.layer.LayerProcessor [LayerProcessor])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv layerProcessorInterfaceArray (* [None] (list_.size)))
    (setv size (len layerProcessorInterfaceArray))
    (for [index (range 0 size)]
      (setv (get layerProcessorInterfaceArray index) (get list_.objectArray index)))
    (self.setLayerProcessorArray layerProcessorInterfaceArray)
    None)
  (defn setPlayerGameInputCompositeInterface [self #^ PlayerGameInputCompositeInterface playerGameInputCompositeInterface]
    (import org.allbinary.game.input.PlayerGameInputCompositeInterface [PlayerGameInputCompositeInterface])
    (setv self.playerGameInputCompositeInterface playerGameInputCompositeInterface)
    None)
  (defn getPlayerGameInputCompositeInterface [self]
    (import org.allbinary.game.input.PlayerGameInputCompositeInterface [PlayerGameInputCompositeInterface])
    (return self.playerGameInputCompositeInterface)))

; from org.allbinary.game.GameInfo import GameInfo
; from org.allbinary.game.input.NullPlayerGameInputComposite import NullPlayerGameInputComposite
; from org.allbinary.game.input.PlayerGameInputCompositeInterface import PlayerGameInputCompositeInterface
; from org.allbinary.graphics.ItemColorFactory import ItemColorFactory
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.layer.LayerProcessor import LayerProcessor
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _AllBinaryGameLayerManager_NULL_ALLBINARY_LAYER_MANAGER []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static AllBinaryGameLayerManager "NULL_ALLBINARY_LAYER_MANAGER" _AllBinaryGameLayerManager_NULL_ALLBINARY_LAYER_MANAGER)
(defn _AllBinaryGameLayerManager_ID []
  (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
  (return (. (SmallIntegerSingletonFactory.getInstance) (getAt 22))))

(lazy_static AllBinaryGameLayerManager "ID" _AllBinaryGameLayerManager_ID)

