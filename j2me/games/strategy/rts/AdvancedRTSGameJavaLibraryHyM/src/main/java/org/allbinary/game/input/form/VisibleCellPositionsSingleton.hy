; 
; AllBinary Open License Version 1 
; Copyright (c) 2006 AllBinary 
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
; package org.allbinary.game.input.form
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.layer.building.event.BuildingEventListenerInterface [BuildingEventListenerInterface])
(import org.allbinary.layer.event.ScrollMapEventListenerInterface [ScrollMapEventListenerInterface])
(defclass VisibleCellPositionsSingleton [#* (java_bases BuildingEventListenerInterface ScrollMapEventListenerInterface)]
  (setv #^ VisibleCellPositionsSingleton instance None)
  (defn _init_fields [self]
    (import javax.microedition.lcdui.game.SimpleTiledLayer [SimpleTiledLayer])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (setv self.stationaryVisibleCellPositions (. (NullUtil.getInstance) NULL_SHORT_ARRAY_ARRAY))
    (setv self.visibleCellPositions (. (NullUtil.getInstance) NULL_SHORT_ARRAY_ARRAY))
    (setv self.currentlyVisibleCellPositions (. (NullUtil.getInstance) NULL_SHORT_ARRAY_ARRAY))
    (setv self.ALL_VISIBLE_TILEDLAYER (SimpleTiledLayer 0 0 0 0))
    (setv self.simpleTiledLayer self.ALL_VISIBLE_TILEDLAYER)
    (setv self.paintSimpleTiledLayer self.ALL_VISIBLE_TILEDLAYER)
    (when (not-in "currentIndex" (vars self))
      (setv self.currentIndex 0))
    None)
  (defn [staticmethod] getInstance []
    (return VisibleCellPositionsSingleton.instance))
  (defn __init__ [self]
    (import org.allbinary.game.layer.building.event.LocalPlayerBuildingEventHandler [LocalPlayerBuildingEventHandler])
    (import org.allbinary.layer.event.ScrollMapEventHandler [ScrollMapEventHandler])
    (__class__._init_fields self)
    (. (LocalPlayerBuildingEventHandler.getInstance) (addListenerInterface self))
    (. (ScrollMapEventHandler.getInstance) (addListenerInterface self))
    None)
  (defn init [self #^ SimpleTiledLayer simpleTiledLayer]
    (import javax.microedition.lcdui.game.SimpleTiledLayer [SimpleTiledLayer])
    (setv self.paintSimpleTiledLayer self.ALL_VISIBLE_TILEDLAYER)
    (setv self.currentIndex 0)
    (setv rows (simpleTiledLayer.getRows))
    (setv columns (simpleTiledLayer.getColumns))
    (setv self.stationaryVisibleCellPositions (lfor _ (range rows) (* [0] columns)))
    (setv self.visibleCellPositions (lfor _ (range rows) (* [0] columns)))
    (setv self.currentlyVisibleCellPositions (lfor _ (range rows) (* [0] columns)))
    (self.setSimpleTiledLayer simpleTiledLayer)
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn onBuildingEvent [self #^ RTSLayerEvent event]
    (import org.allbinary.game.layer.RTSLayerEvent [RTSLayerEvent])
    (setv self.paintSimpleTiledLayer self.simpleTiledLayer)
    None)
  (defn onMoveEvent [self #^ ScrollMapEvent scrollMapEvent]
    (import org.allbinary.layer.event.ScrollMapEvent [ScrollMapEvent])
    (self.move (scrollMapEvent.getDx) (scrollMapEvent.getDy))
    None)
  (defn addStationaryCellPositions [self #^ BasicArrayList list_]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (for [index (range (if (and (<= (setx _jw (- (list_.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv cellPosition (list_.get index))
      (+= (get (get self.stationaryVisibleCellPositions (cellPosition.getRow)) (cellPosition.getColumn)) 1))
    None)
  (defn removeStationaryCellPositions [self #^ BasicArrayList list_]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (for [index (range (if (and (<= (setx _jw (- (list_.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv cellPosition (list_.get index))
      (-= (get (get self.stationaryVisibleCellPositions (cellPosition.getRow)) (cellPosition.getColumn)) 1))
    None)
  (defn update [self]
    (when (= self.currentIndex 0)
      (setv temp self.currentlyVisibleCellPositions)
      (setv self.currentlyVisibleCellPositions self.visibleCellPositions)
      (setv self.visibleCellPositions temp)
      (for [index (range (if (and (<= (setx _jw (- (len self.visibleCellPositions) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
        (for [index2 (range (if (and (<= (setx _jw (- (len (get self.visibleCellPositions 0)) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
          (setv (get (get self.visibleCellPositions index) index2) (get (get self.stationaryVisibleCellPositions index) index2)))))
    (setv self.currentIndex (if (!= self.currentIndex 2147483647) (+ self.currentIndex 1) (- 2147483648)))
    (when (> self.currentIndex 10)
      (setv self.currentIndex 0))
    None)
  (defn shouldProcess [self]
    (if (= self.currentIndex 0)
      (return True)
      (return False))
    None)
  (defn addCellPositions [self #^ BasicArrayList list_]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (for [index (range (if (and (<= (setx _jw (- (list_.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv cellPosition (list_.get index))
      (+= (get (get self.visibleCellPositions (cellPosition.getRow)) (cellPosition.getColumn)) 1))
    None)
  (defn isVisible [self #^ CellPosition cellPosition]
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (if (> (get (get self.visibleCellPositions (cellPosition.getRow)) (cellPosition.getColumn)) 0)
      (return True)
      (return False))
    None)
  (defn move [self #^ int dx #^ int dy]
    (. (self.getSimpleTiledLayer) (moveDXY dx dy))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.paintSimpleTiledLayer.paint graphics self.currentlyVisibleCellPositions)
    None)
  (defn setSimpleTiledLayer [self #^ SimpleTiledLayer simpleTiledLayer]
    (import javax.microedition.lcdui.game.SimpleTiledLayer [SimpleTiledLayer])
    (setv self.simpleTiledLayer simpleTiledLayer)
    None)
  (defn getSimpleTiledLayer [self]
    (import javax.microedition.lcdui.game.SimpleTiledLayer [SimpleTiledLayer])
    (return self.simpleTiledLayer)))

; from javax.microedition.lcdui.game.SimpleTiledLayer import SimpleTiledLayer
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.layer.RTSLayerEvent import RTSLayerEvent
; from org.allbinary.game.layer.building.event.LocalPlayerBuildingEventHandler import LocalPlayerBuildingEventHandler
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.graphics.CellPosition import CellPosition
; from org.allbinary.layer.event.ScrollMapEvent import ScrollMapEvent
; from org.allbinary.layer.event.ScrollMapEventHandler import ScrollMapEventHandler
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings
(defn _VisibleCellPositionsSingleton_instance []
  (return (VisibleCellPositionsSingleton)))

(lazy_static VisibleCellPositionsSingleton "instance" _VisibleCellPositionsSingleton_instance)

