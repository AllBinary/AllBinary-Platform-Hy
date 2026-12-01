; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.game.behavior.topview.placement
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import org.allbinary.game.behavior.topview.placement.TileMapPlacementVisitor [TileMapPlacementVisitor])
(defclass [java_inherited_overloads] PropsTileMapPlacementVisitor [TileMapPlacementVisitor]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "randomFactory" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.rand.MyRandomFactory [MyRandomFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.randomFactory (MyRandomFactory.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn visit [self lastMap mapData]
    (import org.mapeditor.core.TileLayer [TileLayer])
    (import org.mapeditor.core.TiledMap [TiledMap])
    (setv layerIndex 0)
    (setv tileLayer (lastMap.getLayer layerIndex))
    (setv mapArray (tileLayer.getMapArray))
    (setv size (len mapData))
    (setv size2 (len (get mapData 0)))
    (for [index (range 0 size)]
      (for [index2 (range 0 size2)]
        (if (= (get (get mapArray index) index2) 14)
          None
          (self.visit2 mapArray mapData index index2))
        (when (= (% index 7) 0)
          (cond
            (= (get (get mapArray index) index2) 19)
              (do
                (setv randomInt (self.randomFactory.getAbsoluteNextIntAllowZero 3))
                (cond
                  (= randomInt 0)
                    (setv (get (get mapData index) index2) 1)
                  (= randomInt 1)
                    (setv (get (get mapData index) index2) 81)
                  (= randomInt 2)
                    (setv (get (get mapData index) index2) 97)))
            (= (get (get mapArray index) index2) 17)
              (do
                (setv randomInt (self.randomFactory.getAbsoluteNextIntAllowZero 3))
                (cond
                  (= randomInt 0)
                    (setv (get (get mapData index) index2) 17)
                  (= randomInt 1)
                    (setv (get (get mapData index) index2) 81)
                  (= randomInt 2)
                    (setv (get (get mapData index) index2) 97)))))
        (when (= (% index2 7) 0)
          (when (= (get (get mapArray index) index2) 34)
            (setv randomInt (self.randomFactory.getAbsoluteNextIntAllowZero 4))
            (cond
              (= randomInt 0)
                (setv (get (get mapData index) index2) 33)
              (= randomInt 1)
                (setv (get (get mapData index) index2) 65)
              (= randomInt 2)
                (setv (get (get mapData index) index2) 81)
              (= randomInt 3)
                (setv (get (get mapData index) index2) 97))))))
    None)
  (defn visit2 [self mapArray mapData index index2]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (setv countX 0)
    (setv countY 0)
    (setv index3 (- index 1))
    (for [index4 (range (- index2 1) 0 (- 1))]
      (-= index3 1)
      (when (or (< index3 0) (< index4 0))
        (return))
      (when (or (!= (get (get mapArray index3) index4) 14) (!= (get (get mapData index3) index4) 0))
        (when (and (> countX 10) (> countY 10))
          (for [index5 (range (+ index3 1) (- index 1))]
            (for [index6 (range (+ index4 1) (- index2 1))]
              (when (or (!= (get (get mapArray index5) index6) 14) (!= (get (get mapData index5) index6) 0))
                (return))))
          (setv x (- index (int (/ countX 2))))
          (setv y (- index2 (int (/ countY 2))))
          (when (and (>= x 0) (>= y 0) (< x (len mapData)) (< y (len (get mapData 0))))
            None))
        (return))
      (+= countY 1)
      (+= countX 1))
    None))

; from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.mapeditor.core.TileLayer import TileLayer
; from org.mapeditor.core.TiledMap import TiledMap

