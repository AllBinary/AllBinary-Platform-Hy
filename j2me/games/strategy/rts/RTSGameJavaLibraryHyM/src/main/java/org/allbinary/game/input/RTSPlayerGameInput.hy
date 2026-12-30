; 
; AllBinary Open License Version 1 
; Copyright (c) 2003 AllBinary 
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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.game.input.PlayerGameInput [PlayerGameInput])
(defclass [java_inherited_overloads] RTSPlayerGameInput [PlayerGameInput]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "inputProcessorArray" None))
    (. (vars self) (setdefault "removeInputProcessorArray" None))
    (. (vars self) (setdefault "inputList" None))
    (. (vars self) (setdefault "isSingleKeyProcessing" False))
    (. (vars self) (setdefault "gameCanvas" None))
    (. (vars self) (setdefault "motionGestureInputList" None))
    (. (vars self) (setdefault "scrollPlayerGameInput" None))
    (. (vars self) (setdefault "selectedRTSLayerPlayerGameInput" None))
    (. (vars self) (setdefault "towerInfoPaintable" None))
    (. (vars self) (setdefault "rtsPlayerLayerInterface" None))
    (. (vars self) (setdefault "layerPositionFinderInterface" None))
    (. (vars self) (setdefault "selectedRtsFormInput" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.InputFeatureFactory [InputFeatureFactory])
    (import org.allbinary.game.input.form.NullRTSFormInputFactory [NullRTSFormInputFactory])
    (setv self.inputProcessorArray (* [None] (. (InputFactory.getInstance) MAX)))
    (setv self.removeInputProcessorArray (* [None] (. (InputFactory.getInstance) MAX)))
    (when (not-in "inputList" (vars self))
      (setv self.inputList None))
    (setv self.isSingleKeyProcessing (or (. (Features.getInstance) (isFeature (. (InputFeatureFactory.getInstance) SINGLE_KEY_REPEAT_PRESS))) (. (Features.getInstance) (isFeature (. (InputFeatureFactory.getInstance) SINGLE_KEY_PRESS)))))
    (when (not-in "gameCanvas" (vars self))
      (setv self.gameCanvas None))
    (setv self.motionGestureInputList (BasicArrayListD))
    (when (not-in "scrollPlayerGameInput" (vars self))
      (setv self.scrollPlayerGameInput None))
    (when (not-in "selectedRTSLayerPlayerGameInput" (vars self))
      (setv self.selectedRTSLayerPlayerGameInput None))
    (when (not-in "towerInfoPaintable" (vars self))
      (setv self.towerInfoPaintable None))
    (when (not-in "rtsPlayerLayerInterface" (vars self))
      (setv self.rtsPlayerLayerInterface None))
    (when (not-in "layerPositionFinderInterface" (vars self))
      (setv self.layerPositionFinderInterface None))
    (setv self.selectedRtsFormInput (NullRTSFormInputFactory.getInstance))
    None)
  (defn __init__ [self #^ AllBinaryGameCanvas gameCanvas #^ BasicArrayList inputList #^ int playerInputId #^ RTSLayerInfoPaintable towerInfoPaintable #^ RTSPlayerLayerInterface rtsPlayerLayerInterface #^ LayerPositionFinderInterface layerPositionFinderInterface #^ SelectRTSLayerVisitorFactoryInterface selectRTSLayerVisitorFactoryInterface]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.SelectedRTSLayersPlayerGameInput [SelectedRTSLayersPlayerGameInput])
    (import org.allbinary.game.input.ScrollMapPlayerGameInput [ScrollMapPlayerGameInput])
    (import org.allbinary.game.layer.RTSLayerInfoPaintable [RTSLayerInfoPaintable])
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas [AllBinaryGameCanvas])
    (import org.allbinary.game.layer.NullRTSLayer [NullRTSLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (. (super) (__init__ inputList (BasicArrayListD) playerInputId))
    (__class__._init_fields self)
    (self.initInputProcessors)
    (setv self.gameCanvas gameCanvas)
    (setv self.inputList inputList)
    (setv self.towerInfoPaintable towerInfoPaintable)
    (setv self.rtsPlayerLayerInterface rtsPlayerLayerInterface)
    (setv self.selectedRTSLayerPlayerGameInput (SelectedRTSLayersPlayerGameInput (self.getRTSLayerInfoPaintable) (self.getRtsPlayerLayerInterface) self.inputList playerInputId selectRTSLayerVisitorFactoryInterface))
    (when (is-not self.rtsPlayerLayerInterface NullRTSLayer.NULL_RTS_LAYER)
      (self.setSelectedRtsFormInput (self.rtsPlayerLayerInterface.getRTSFormInput)))
    (setv geographicMapCompositeInterface (self.gameCanvas.getLayerManager))
    (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
    (setv self.scrollPlayerGameInput (ScrollMapPlayerGameInput geographicMapInterface self.inputList playerInputId))
    (setv self.layerPositionFinderInterface layerPositionFinderInterface)
    None)
  (defn setAllBinaryGameLayerManager [self #^ AllBinaryGameLayerManager allBinaryGameLayerManager]
    (import org.allbinary.game.input.form.NullRTSFormInputFactory [NullRTSFormInputFactory])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (self.selectedRTSLayerPlayerGameInput.setAllBinaryGameLayerManager allBinaryGameLayerManager)
    (when (is-not self.selectedRtsFormInput (NullRTSFormInputFactory.getInstance))
      (self.selectedRtsFormInput.setAllBinaryGameLayerManager allBinaryGameLayerManager))
    None)
  (defn onDisplayChangeEvent [self #^ DisplayChangeEvent displayChangeEvent]
    (import org.allbinary.graphics.displayable.event.DisplayChangeEvent [DisplayChangeEvent])
    (try
      (self.logUtil.putF self.commonStrings.START self "onDisplayChangeEvent")
      (. (self.getRTSLayerInfoPaintable) (update))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "onDisplayChangeEvent" e)))
    None)
  (defn left [self]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (. (self.rtsPlayerLayerInterface.getCurrentScrollSelectionForm) (processInputKey Canvas.LEFT))
    None)
  (defn right [self]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (. (self.rtsPlayerLayerInterface.getCurrentScrollSelectionForm) (processInputKey Canvas.RIGHT))
    None)
  (defn initInputProcessors [self]
    (import org.allbinary.game.input.RTSPlayerLeftGameInputProcessor [RTSPlayerLeftGameInputProcessor])
    (import org.allbinary.game.input.RTSPlayerRightGameInputProcessor [RTSPlayerRightGameInputProcessor])
    (import org.allbinary.game.input.RTSPlayerFireGameInputProcessor [RTSPlayerFireGameInputProcessor])
    (import org.allbinary.game.input.GameInputProcessorUtil [GameInputProcessorUtil])
    (import org.allbinary.game.input.GameInputProcessorUtil [GameInputProcessorUtil])
    (import javax.microedition.lcdui.Canvas [Canvas])
    (self.inputProcessorArray.__setitem__ Canvas.LEFT (RTSPlayerLeftGameInputProcessor self))
    (setv (get self.inputProcessorArray Canvas.KEY_NUM0) (get self.inputProcessorArray Canvas.LEFT))
    (self.inputProcessorArray.__setitem__ Canvas.RIGHT (RTSPlayerRightGameInputProcessor self))
    (setv (get self.inputProcessorArray Canvas.KEY_POUND) (get self.inputProcessorArray Canvas.RIGHT))
    (self.removeInputProcessorArray.__setitem__ Canvas.KEY_NUM1 (RTSPlayerFireGameInputProcessor self))
    (setv (get self.removeInputProcessorArray Canvas.KEY_NUM3) (get self.removeInputProcessorArray Canvas.KEY_NUM1))
    (setv (get self.removeInputProcessorArray Canvas.KEY_NUM3) (get self.removeInputProcessorArray Canvas.KEY_NUM1))
    (setv (get self.removeInputProcessorArray Canvas.LEFT) (get self.removeInputProcessorArray Canvas.KEY_NUM1))
    (setv (get self.removeInputProcessorArray Canvas.RIGHT) (get self.removeInputProcessorArray Canvas.KEY_NUM1))
    (setv (get self.removeInputProcessorArray Canvas.KEY_NUM0) (get self.removeInputProcessorArray Canvas.KEY_NUM1))
    (setv (get self.removeInputProcessorArray Canvas.KEY_POUND) (get self.removeInputProcessorArray Canvas.KEY_NUM1))
    (GameInputProcessorUtil.init self.inputProcessorArray)
    (GameInputProcessorUtil.init self.removeInputProcessorArray)
    None)
  (defn processInput [self #^ AllBinaryLayerManager layerManager]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (try
      (self.processMotionInput layerManager)
      (setv size (self.inputList.size))
      (setv key 0)
      (for [index (range 0 size)]
        (setv gameKeyEvent (self.inputList.get index))
        (setv key (gameKeyEvent.getKey))
        (. (self.getScrollPlayerGameInput) (processInputKey key))
        (. (self.getSelectedBuildingPlayerGameInput) (processInputKey key))
        (. (get self.inputProcessorArray key) (processEvent layerManager gameKeyEvent))
        (. (get self.removeInputProcessorArray key) (processEvent layerManager gameKeyEvent)))
      (if (java_predicate self "isIsSingleKeyProcessing")
        (self.clear)
        (self.update))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.gameInputStrings.PROCESS_INPUT e)))
    None)
  (defn processMotionInput [self #^ AllBinaryLayerManager layerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None)
  (defn select [self #^ MotionGestureEvent motionGestureEvent]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.input.motion.gesture.observer.MotionGestureEvent [MotionGestureEvent])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.media.audio.SecondaryPlayerQueueFactory [SecondaryPlayerQueueFactory])
    (import org.allbinary.media.audio.SelectSound [SelectSound])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (setv point (motionGestureEvent.getCurrentPoint))
    (setv geographicMapCompositeInterface (self.gameCanvas.getLayerManager))
    (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
    (setv allBinaryTiledLayer (geographicMapInterface.getAllBinaryTiledLayer))
    (setv x (+ (point.getX) (allBinaryTiledLayer.getXP)))
    (setv y (+ (point.getY) (allBinaryTiledLayer.getYP)))
    (setv geographicMapCellPosition (geographicMapInterface.getCellPositionAtXYNoThrow x y))
    (if (is-not geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
      (do
        (. (SecondaryPlayerQueueFactory.getInstance) (add (SelectSound.getInstance)))
        (setv layer (self.layerPositionFinderInterface.getLayerInterface geographicMapCellPosition))
        (if (is layer AllBinaryLayer.NULL_ALLBINARY_LAYER)
          (setv layer (CollidableDestroyableDamageableLayer.getNullInstance))
          (setv geographicMapCellPosition (geographicMapInterface.getCellPositionAtXY (layer.getXP) (layer.getYP))))
        (setv foundRTSLayer layer)
        (self.setSelectedRTSLayer foundRTSLayer geographicMapCellPosition))
      (do
        (setv commonLabels (CommonLabels.getInstance))
        (self.logUtil.putF (str (. (StringMaker) (append "Off Of Map -") (append commonLabels.WIDTH_LABEL) (appendint (int (allBinaryTiledLayer.getWidth))) (append commonLabels.HEIGHT_LABEL) (appendint (int (allBinaryTiledLayer.getHeight))))) self "select")))
    None)
  (defn setSelectedRTSLayer [self #^ CollidableDestroyableDamageableLayer rtsLayer #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (. (self.getSelectedBuildingPlayerGameInput) (setSelectedRTSLayer rtsLayer))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (setv geographicMapCellPosition (. (self.getSelectedRtsFormInput) (getSelectedGeographicCellPosition)))
    (setv geographicMapCompositeInterface (self.gameCanvas.getLayerManager))
    (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
    (setv allBinaryTiledLayer (geographicMapInterface.getAllBinaryTiledLayer))
    (graphics.setColor (int (. (BasicColorFactory.getInstance) GREEN)))
    (setv list_ (. (self.getSelectedBuildingPlayerGameInput) (getPaintSelectedRTSLayersList)))
    (setv width 0)
    (setv height 0)
    (cond
      (> (list_.size) 0)
        (for [index (range (if (and (<= (setx _jw (- (list_.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
          (setv rtsLayer (list_.get index))
          (setv width (rtsLayer.getWidth))
          (setv height (rtsLayer.getHeight))
          (graphics.drawRect (- (rtsLayer.getXP) (allBinaryTiledLayer.getXP)) (- (rtsLayer.getYP) (allBinaryTiledLayer.getYP)) width height))
      (is-not geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        (do
          (setv point (geographicMapCellPosition.getPoint))
          (setv width (allBinaryTiledLayer.getCellWidth))
          (setv height (allBinaryTiledLayer.getCellHeight))
          (graphics.drawRect (- (point.getX) (allBinaryTiledLayer.getXP)) (- (point.getY) (allBinaryTiledLayer.getYP)) width height)))
    None)
  (defn updatePaintable [self]
    None)
  (defn getSelectedBuildingPlayerGameInput [self]
    (return self.selectedRTSLayerPlayerGameInput))
  (defn getSelectedRtsFormInput [self]
    (import org.allbinary.game.input.form.RTSFormInput [RTSFormInput])
    (return self.selectedRtsFormInput))
  (defn setSelectedRtsFormInput [self #^ RTSFormInput selectedRtsFormInput]
    (import org.allbinary.game.input.form.RTSFormInput [RTSFormInput])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (self.logUtil.putF (str (. (StringMaker) (append "RTSFormInput: ") (append (. (StringUtil.getInstance) (toString selectedRtsFormInput))))) self "setSelectedRtsFormInput")
    (setv self.selectedRtsFormInput selectedRtsFormInput)
    None)
  (defn getRtsPlayerLayerInterface [self]
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (return self.rtsPlayerLayerInterface))
  (defn getRTSLayerInfoPaintable [self]
    (import org.allbinary.game.layer.RTSLayerInfoPaintable [RTSLayerInfoPaintable])
    (return self.towerInfoPaintable))
  (defn getMotionGestureInputList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.motionGestureInputList))
  (defn getGameCanvas [self]
    (import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas [AllBinaryGameCanvas])
    (return self.gameCanvas))
  (defn isIsSingleKeyProcessing [self]
    (return self.isSingleKeyProcessing))
  (defn getScrollPlayerGameInput [self]
    (return self.scrollPlayerGameInput)))

; from javax.microedition.lcdui.Canvas import Canvas
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.input.form.RTSFormInput import RTSFormInput
; from org.allbinary.game.layer.RTSLayer import RTSLayer
; from org.allbinary.game.layer.RTSLayerInfoPaintable import RTSLayerInfoPaintable
; from org.allbinary.game.layer.RTSPlayerLayerInterface import RTSPlayerLayerInterface
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.InputFeatureFactory import InputFeatureFactory
; from org.allbinary.game.displayable.canvas.AllBinaryGameCanvas import AllBinaryGameCanvas
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.game.input.form.NullRTSFormInputFactory import NullRTSFormInputFactory
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.game.layer.NullRTSLayer import NullRTSLayer
; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.displayable.event.DisplayChangeEvent import DisplayChangeEvent
; from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.media.audio.SecondaryPlayerQueueFactory import SecondaryPlayerQueueFactory
; from org.allbinary.media.audio.SelectSound import SelectSound
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
; from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
; from org.allbinary.string.CommonLabels import CommonLabels
(import org.allbinary.game.input.InputFactory [InputFactory])

