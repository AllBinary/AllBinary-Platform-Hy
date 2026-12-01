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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TiledLayerUtil []
  (setv #^ TiledLayerUtil instance None)
  (defn [staticmethod] getInstance []
    (return TiledLayerUtil.instance))
  (defn keepOnBorderdMapX [self terrainTiledLayer x width mapBorderBufferWidth]
    (setv newX x)
    (setv maxRight (- (terrainTiledLayer.getWidth) width mapBorderBufferWidth))
    (when (> (+ x width) maxRight)
      (setv newX maxRight))
    (when (< x mapBorderBufferWidth)
      (setv newX mapBorderBufferWidth))
    (return newX))
  (defn keepOnBorderdMapY [self terrainTiledLayer y height mapBorderBufferHeight]
    (setv newY y)
    (setv maxBottom (- (terrainTiledLayer.getHeight) height mapBorderBufferHeight))
    (when (> (+ y height) maxBottom)
      (setv newY maxBottom))
    (when (< y mapBorderBufferHeight)
      (setv newY mapBorderBufferHeight))
    (return newY))
  (defn keepOnMapX [self terrainTiledLayer x width]
    (setv newX x)
    (setv maxRight (- (terrainTiledLayer.getWidth) width))
    (when (>= x maxRight)
      (setv newX maxRight))
    (when (< x 0)
      (setv newX 0))
    (return newX))
  (defn keepOnMapY [self terrainTiledLayer y height]
    (setv newY y)
    (setv maxBottom (- (terrainTiledLayer.getHeight) height))
    (when (>= y maxBottom)
      (setv newY maxBottom))
    (when (< y 0)
      (setv newY 0))
    (return newY)))

(defn _TiledLayerUtil_instance []
  (return (TiledLayerUtil)))

(lazy_static TiledLayerUtil "instance" _TiledLayerUtil_instance)

