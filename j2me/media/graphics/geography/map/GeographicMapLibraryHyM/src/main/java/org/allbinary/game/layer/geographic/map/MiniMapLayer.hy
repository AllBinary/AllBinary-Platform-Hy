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
; package org.allbinary.game.layer.geographic.map
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import threading)
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
(import org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventListenerInterface [GeographicMapCellPositionEventListenerInterface])
(defclass [java_inherited_overloads] MiniMapLayer [#* (java_bases AllBinaryLayer GeographicMapCellPositionEventListenerInterface)]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "lockObject" None))
    (. (vars self) (setdefault "allBinaryTiledLayer" None))
    (. (vars self) (setdefault "geographicMapCellPositionFactory" None))
    (. (vars self) (setdefault "list_" None))
    (. (vars self) (setdefault "basicColorList" None))
    (. (vars self) (setdefault "positionList" None))
    (. (vars self) (setdefault "animationInterface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (when (not-in "allBinaryTiledLayer" (vars self))
      (setv self.allBinaryTiledLayer None))
    (when (not-in "geographicMapCellPositionFactory" (vars self))
      (setv self.geographicMapCellPositionFactory None))
    (when (not-in "list_" (vars self))
      (setv self.list_ None))
    (when (not-in "basicColorList" (vars self))
      (setv self.basicColorList None))
    (when (not-in "positionList" (vars self))
      (setv self.positionList None))
    (when (not-in "animationInterface" (vars self))
      (setv self.animationInterface None))
    None)
  (defn __init__ [self #^ BasicGeographicMap geographicMapInterface #^ ViewPositionBase viewPosition]
    (__class__._java_defaults self)
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.animation.vector.CircleFilledAnimation [CircleFilledAnimation])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventHandler [GeographicMapCellPositionEventHandler])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (. (super) (__init__ (. (StringUtil.getInstance) EMPTY_STRING) (Rectangle (. (PointFactory.getInstance) (createXY 0 (viewPosition.getY))) (. (geographicMapInterface.getAllBinaryTiledLayer) (getWidth)) (. (geographicMapInterface.getAllBinaryTiledLayer) (getHeight))) viewPosition))
    (__class__._init_fields self)
    (setv self.allBinaryTiledLayer (geographicMapInterface.getAllBinaryTiledLayer))
    (setv self.geographicMapCellPositionFactory (geographicMapInterface.getGeographicMapCellPositionFactory))
    (setv self.animationInterface (CircleFilledAnimation (self.allBinaryTiledLayer.getCellWidth) (self.allBinaryTiledLayer.getCellHeight) (. (BasicColorFactory.getInstance) WHITE)))
    (setv self.list_ (BasicArrayListD))
    (setv self.basicColorList (BasicArrayListD))
    (setv self.positionList (BasicArrayListD))
    (. (GeographicMapCellPositionEventHandler.getInstance) (addListener self))
    (self.init)
    None)
  (defn init [self]
    (self.allBinaryTiledLayer.setPosition self.x self.y self.z)
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn onRemoveGeographicMapCellPositionEvent [self #^ GeographicMapCellPositionEvent geographicMapCellPositionEvent]
    (import org.allbinary.graphics.color.ColorCompositeInterface [ColorCompositeInterface])
    (import org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEvent [GeographicMapCellPositionEvent])
    (with [(java_monitor self.lockObject)]
      (setv colorCompositeInterface (geographicMapCellPositionEvent.getSource))
      (setv index (self.list_.indexOf colorCompositeInterface))
      (when (>= index 0)
        (self.list_.removeAt index)
        (self.basicColorList.removeAt index)
        (self.positionList.removeAt index)))
    None)
  (defn onGeographicMapCellPositionEvent [self #^ GeographicMapCellPositionEvent geographicMapCellPositionEvent]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.color.ColorCompositeInterface [ColorCompositeInterface])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEvent [GeographicMapCellPositionEvent])
    (with [(java_monitor self.lockObject)]
      (setv colorCompositeInterface (geographicMapCellPositionEvent.getSource))
      (setv layerIndex (- 1))
      (setv size (self.list_.size))
      (setv nextColorCompositeInterface None)
      (for [index (range 0 size)]
        (setv nextColorCompositeInterface (self.list_.get index))
        (when (is nextColorCompositeInterface colorCompositeInterface)
          (setv layerIndex index)
          (break)))
      (setv geographicMapCellPosition (self.geographicMapCellPositionFactory.getInstance (geographicMapCellPositionEvent.getGeographicMapCellPosition)))
      (setv point (geographicMapCellPosition.getPoint))
      (if (= layerIndex (- 1))
        (do
          (self.list_.add colorCompositeInterface)
          (setv basicColor (colorCompositeInterface.getBasicColorP))
          (self.basicColorList.add basicColor)
          (self.positionList.add point)
          (setv layerIndex (if (and (<= (setx _jw (- (self.basicColorList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
        (self.positionList.set layerIndex point)))
    None)
  (defn paintDots [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv localPositionList self.positionList)
    (setv localBasicColorList self.basicColorList)
    (setv length (localPositionList.size))
    (setv point None)
    (setv basicColor None)
    (setv index length)
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv point (localPositionList.get index))
      (setv basicColor (localBasicColorList.get index))
      (graphics.setColor (int basicColor))
      (self.animationInterface.setBasicColorP basicColor)
      (self.animationInterface.paintXY graphics (+ (point.getX) self.x) (+ (point.getY) self.y)))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.allBinaryTiledLayer.paint graphics)
    (self.paintDots graphics)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.animation.vector.CircleFilledAnimation import CircleFilledAnimation
; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.color.ColorCompositeInterface import ColorCompositeInterface
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory import BasicGeographicMapCellPositionFactory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEvent import GeographicMapCellPositionEvent
; from org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventHandler import GeographicMapCellPositionEventHandler
; from org.allbinary.thread.SynchObject import SynchObject
; from org.allbinary.view.ViewPositionBase import ViewPositionBase

