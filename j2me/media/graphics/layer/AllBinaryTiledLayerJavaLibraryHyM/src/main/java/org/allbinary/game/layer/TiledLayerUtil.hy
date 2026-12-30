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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TiledLayerUtil []
  (setv #^ TiledLayerUtil instance None)
  (defn [staticmethod] getInstance []
    (return TiledLayerUtil.instance))
  (defn keepOnBorderdMapX [self #^ AllBinaryTiledLayer terrainTiledLayer #^ int x #^ int width #^ int mapBorderBufferWidth]
    (setv newX x)
    (setv maxRight (- (terrainTiledLayer.getWidth) width mapBorderBufferWidth))
    (when (> (if (and (<= (setx _jw (+ x width)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) maxRight)
      (setv newX maxRight))
    (when (< x mapBorderBufferWidth)
      (setv newX mapBorderBufferWidth))
    (return newX))
  (defn keepOnBorderdMapY [self #^ AllBinaryTiledLayer terrainTiledLayer #^ int y #^ int height #^ int mapBorderBufferHeight]
    (setv newY y)
    (setv maxBottom (- (terrainTiledLayer.getHeight) height mapBorderBufferHeight))
    (when (> (if (and (<= (setx _jw (+ y height)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) maxBottom)
      (setv newY maxBottom))
    (when (< y mapBorderBufferHeight)
      (setv newY mapBorderBufferHeight))
    (return newY))
  (defn keepOnMapX [self #^ AllBinaryTiledLayer terrainTiledLayer #^ int x #^ int width]
    (setv newX x)
    (setv maxRight (- (terrainTiledLayer.getWidth) width))
    (when (>= x maxRight)
      (setv newX maxRight))
    (when (< x 0)
      (setv newX 0))
    (return newX))
  (defn keepOnMapY [self #^ AllBinaryTiledLayer terrainTiledLayer #^ int y #^ int height]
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

