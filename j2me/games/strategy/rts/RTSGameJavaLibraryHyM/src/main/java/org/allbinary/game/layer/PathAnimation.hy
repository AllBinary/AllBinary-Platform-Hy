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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.Animation [Animation])
(defclass [java_inherited_overloads] PathAnimation [Animation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "linePathAnimation" None))
    (. (vars self) (setdefault "pathFindingLayer" None))
    (. (vars self) (setdefault "allBinaryGameLayerManagerP" None))
    (. (vars self) (setdefault "startColor" None))
    (. (vars self) (setdefault "middleColor" None))
    (. (vars self) (setdefault "endColor" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "linePathAnimation" (vars self))
      (setv self.linePathAnimation None))
    (when (not-in "pathFindingLayer" (vars self))
      (setv self.pathFindingLayer None))
    (setv self.allBinaryGameLayerManagerP (AllBinaryGameLayerManager.getNullInstance))
    (setv self.startColor (. (BasicColorFactory.getInstance) RED))
    (setv self.middleColor (. (BasicColorFactory.getInstance) BLUE))
    (setv self.endColor (. (BasicColorFactory.getInstance) GREEN))
    None)
  (defn __init__ [self #^ PathFindingLayerInterface pathFindingLayer #^ LinePathAnimation linePathAnimation]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.pathFindingLayer pathFindingLayer)
    (setv self.linePathAnimation linePathAnimation)
    None)
  (defn setAllBinaryGameLayerManager [self #^ AllBinaryGameLayerManager allBinaryGameLayerManager]
    (setv self.allBinaryGameLayerManagerP allBinaryGameLayerManager)
    None)
  (defn nextFrame [self]
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.displayable.CanvasStrings [CanvasStrings])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (setv waypointBehaviorBase (self.pathFindingLayer.getWaypointBehavior))
      (when (is-not waypointBehaviorBase None)
        (setv geographicMapCellHistory (waypointBehaviorBase.getCurrentGeographicMapCellHistory))
        (setv list_ (geographicMapCellHistory.getTracked))
        (setv size (list_.size))
        (when (> size 0)
          (setv geographicMapCompositeInterface self.allBinaryGameLayerManagerP)
          (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
          (setv tiledLayer (geographicMapInterface.getAllBinaryTiledLayer))
          (setv geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
          (setv nextPoint None)
          (setv point None)
          (setv start (if (and (<= (setx _jw (- size 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
          (for [index (range 0 (if (and (<= (setx _jw (- size 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))]
            (cond
              (= index start)
                (do
                  (self.setBasicColorP self.startColor)
                  (self.basicSetColorUtil.setBasicColorP3 graphics (self.getBasicColorP) (self.getColor)))
              (geographicMapCellHistory.isVisited geographicMapCellPosition)
                (do
                  (self.setBasicColorP self.endColor)
                  (self.basicSetColorUtil.setBasicColorP3 graphics (self.getBasicColorP) (self.getColor)))
              True
                (do
                  (self.setBasicColorP self.middleColor)
                  (self.basicSetColorUtil.setBasicColorP3 graphics (self.getBasicColorP) (self.getColor))))
            (setv geographicMapCellPosition (list_.get index))
            (setv point (geographicMapCellPosition.getMidPoint))
            (setv geographicMapCellPosition (list_.get (if (and (<= (setx _jw (+ index 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
            (setv nextPoint (geographicMapCellPosition.getMidPoint))
            (self.linePathAnimation.paint graphics point nextPoint tiledLayer))))
      (except [e Exception]
        (self.logUtil.putF "Cleared Target" self (. (CanvasStrings.getInstance) PAINT))))
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.displayable.CanvasStrings import CanvasStrings
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellHistory import GeographicMapCellHistory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
; from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
; from org.allbinary.util.BasicArrayList import BasicArrayList
(import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])

