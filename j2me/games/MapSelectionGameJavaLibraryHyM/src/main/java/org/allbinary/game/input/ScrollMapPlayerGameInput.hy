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
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
(defclass [java_inherited_overloads] ScrollMapPlayerGameInput [PlayerGameInput]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "inputProcessorArray" None))
    (. (vars self) (setdefault "border" 0))
    (. (vars self) (setdefault "inputList" None))
    (. (vars self) (setdefault "isSingleKeyProcessing" False))
    (. (vars self) (setdefault "geographicMapInterface" None))
    (. (vars self) (setdefault "maxBottom" 0))
    (. (vars self) (setdefault "maxRight" 0))
    (. (vars self) (setdefault "scrollMapEvent" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.InputFeatureFactory [InputFeatureFactory])
    (import org.allbinary.layer.event.ScrollMapEvent [ScrollMapEvent])
    (setv self.inputProcessorArray (* [None] (. (InputFactory.getInstance) MAX)))
    (setv self.border 150)
    (when (not-in "inputList" (vars self))
      (setv self.inputList None))
    (setv self.isSingleKeyProcessing (or (. (Features.getInstance) (isFeature (. (InputFeatureFactory.getInstance) SINGLE_KEY_REPEAT_PRESS))) (. (Features.getInstance) (isFeature (. (InputFeatureFactory.getInstance) SINGLE_KEY_PRESS)))))
    (when (not-in "geographicMapInterface" (vars self))
      (setv self.geographicMapInterface None))
    (when (not-in "maxBottom" (vars self))
      (setv self.maxBottom 0))
    (when (not-in "maxRight" (vars self))
      (setv self.maxRight 0))
    (setv self.scrollMapEvent (ScrollMapEvent self))
    None)
  (defn __init__ [self #^ BasicGeographicMap geographicMapInterface #^ BasicArrayList list_ #^ int playerInputId]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (. (super) (__init__ list_ (BasicArrayListD) playerInputId))
    (__class__._init_fields self)
    (self.initInputProcessors)
    (setv self.geographicMapInterface geographicMapInterface)
    (setv self.inputList list_)
    (self.init)
    None)
  (defn move [self #^ int dx #^ int dy]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.layer.event.ScrollMapEventHandler [ScrollMapEventHandler])
    (setv terrainTiledLayer (self.geographicMapInterface.getAllBinaryTiledLayer))
    (terrainTiledLayer.moveDXY (if (and (<= (setx _jw (- dx)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (- dy)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (self.scrollMapEvent.setDxDy (if (and (<= (setx _jw (- dx)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (- dy)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (. (ScrollMapEventHandler.getInstance) (fireEvent self.scrollMapEvent))
    None)
  (defn init [self]
    (setv self.maxBottom (self.getSpecialHeight))
    (setv self.maxRight (self.getSpecialWidth))
    None)
  (defn scrollMiddleX [self]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (setv terrainTiledLayer (self.geographicMapInterface.getAllBinaryTiledLayer))
    (setv displayInfo (DisplayInfoSingleton.getInstance))
    (self.move (- (terrainTiledLayer.getXP)) 0)
    (if (< (terrainTiledLayer.getWidth) (displayInfo.getLastWidth))
      (do
        (setv diffX (>> (- (displayInfo.getLastWidth) (terrainTiledLayer.getWidth)) 1))
        (self.move (if (and (<= (setx _jw (- diffX)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 0))
      (do
        (setv diffX (>> (- (terrainTiledLayer.getWidth) (displayInfo.getLastWidth)) 1))
        (self.move diffX 0)))
    None)
  (defn scrollY [self #^ int anchor]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (setv terrainTiledLayer (self.geographicMapInterface.getAllBinaryTiledLayer))
    (setv displayInfo (DisplayInfoSingleton.getInstance))
    (cond
      (= anchor Graphics.TOP)
        (self.logUtil.putF "Top" self "scrollY")
      (= anchor Graphics.BOTTOM)
        (do
          (self.logUtil.putF "Bottom" self "scrollY")
          (setv diffY (- (terrainTiledLayer.getHeight) (displayInfo.getLastHeight)))
          (self.move 0 diffY))
      (= anchor Graphics.VCENTER)
        (do
          (self.logUtil.putF "Center" self "scrollY")
          (setv diffY (java_divide (- (terrainTiledLayer.getHeight) (displayInfo.getLastHeight)) 2))
          (self.move 0 diffY))
      True
        (raise (Exception "No Such Anchor Supported")))
    None)
  (defn up [self]
    (setv y (- (. (self.geographicMapInterface.getAllBinaryTiledLayer) (getYP)) 10))
    (when (self.keepOnMapMinY y)
      (self.move 0 (- 10)))
    None)
  (defn down [self]
    (setv y (+ (- (. (self.geographicMapInterface.getAllBinaryTiledLayer) (getYP))) 10))
    (when (self.keepOnMapMaxY y)
      (self.move 0 10))
    None)
  (defn right [self]
    (setv x (+ (. (self.geographicMapInterface.getAllBinaryTiledLayer) (getYP)) 10))
    (when (self.keepOnMapMinX x)
      (self.move 10 0))
    None)
  (defn left [self]
    (setv x (- (- (. (self.geographicMapInterface.getAllBinaryTiledLayer) (getYP))) 10))
    (when (self.keepOnMapMaxX x)
      (self.move (- 10) 0))
    None)
  (defn initInputProcessors [self]
    (import org.allbinary.game.input.ScrollMapUpGameInputProcessor [ScrollMapUpGameInputProcessor])
    (import org.allbinary.game.input.ScrollMapDownGameInputProcessor [ScrollMapDownGameInputProcessor])
    (import org.allbinary.game.input.ScrollMapRightGameInputProcessor [ScrollMapRightGameInputProcessor])
    (import org.allbinary.game.input.ScrollMapLeftGameInputProcessor [ScrollMapLeftGameInputProcessor])
    (import org.allbinary.game.input.GameInputProcessorUtil [GameInputProcessorUtil])
    (import javax.microedition.lcdui.Canvas [Canvas])
    (self.inputProcessorArray.__setitem__ Canvas.UP (ScrollMapUpGameInputProcessor self))
    (self.inputProcessorArray.__setitem__ Canvas.DOWN (ScrollMapDownGameInputProcessor self))
    (self.inputProcessorArray.__setitem__ Canvas.KEY_NUM9 (ScrollMapRightGameInputProcessor self))
    (self.inputProcessorArray.__setitem__ Canvas.KEY_NUM7 (ScrollMapLeftGameInputProcessor self))
    (GameInputProcessorUtil.init self.inputProcessorArray)
    None)
  (defn processInputKey [self #^ int key]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (. (get self.inputProcessorArray key) (processEvent (AllBinaryGameLayerManager.getNullInstance) GameKeyEvent.NONE))
    None)
  (defn processInput [self #^ AllBinaryLayerManager layerManager]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (try
      (setv size (self.inputList.size))
      (setv key 0)
      (for [index (range 0 size)]
        (setv gameKeyEvent (self.inputList.get index))
        (setv key (gameKeyEvent.getKey))
        (self.processInputKey key))
      (if self.isSingleKeyProcessing
        (self.clear)
        (self.update))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.gameInputStrings.PROCESS_INPUT e)))
    None)
  (defn getSpecialHeight [self]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (setv terrainTiledLayer (self.geographicMapInterface.getAllBinaryTiledLayer))
    (setv displayInfo (DisplayInfoSingleton.getInstance))
    (if (> (terrainTiledLayer.getHeight) (displayInfo.getLastHeight))
      (return (- (terrainTiledLayer.getHeight) (displayInfo.getLastHeight)))
      (return (+ (- (displayInfo.getLastHeight) (terrainTiledLayer.getHeight)) (terrainTiledLayer.getCellHeight))))
    None)
  (defn getSpecialWidth [self]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (setv terrainTiledLayer (self.geographicMapInterface.getAllBinaryTiledLayer))
    (setv displayInfo (DisplayInfoSingleton.getInstance))
    (if (> (terrainTiledLayer.getWidth) (displayInfo.getLastWidth))
      (return (- (terrainTiledLayer.getWidth) (displayInfo.getLastWidth)))
      (return (+ (- (displayInfo.getLastWidth) (terrainTiledLayer.getWidth)) (terrainTiledLayer.getCellWidth))))
    None)
  (defn keepOnMapMaxY [self #^ int newY]
    (setv y (. (self.geographicMapInterface.getAllBinaryTiledLayer) (getYP)))
    (if (> y (if (and (<= (setx _jw (+ self.maxBottom self.border)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (return False)
      (return True))
    None)
  (defn keepOnMapMinY [self #^ int newY]
    (setv y (. (self.geographicMapInterface.getAllBinaryTiledLayer) (getYP)))
    (if (< y (if (and (<= (setx _jw (- self.border)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (return False)
      (return True))
    None)
  (defn keepOnMapMaxX [self #^ int newX]
    (setv x (. (self.geographicMapInterface.getAllBinaryTiledLayer) (getXP)))
    (if (< x (if (and (<= (setx _jw (- (if (and (<= (setx _jw (- self.maxRight)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) self.border)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (return False)
      (return True))
    None)
  (defn keepOnMapMinX [self #^ int newX]
    (setv x (. (self.geographicMapInterface.getAllBinaryTiledLayer) (getXP)))
    (if (> x self.border)
      (return False)
      (return True))
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.InputFeatureFactory import InputFeatureFactory
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.layer.event.ScrollMapEvent import ScrollMapEvent
; from org.allbinary.layer.event.ScrollMapEventHandler import ScrollMapEventHandler
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(import org.allbinary.game.input.InputFactory [InputFactory])

