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
; package org.allbinary.game.view
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.view.ViewPosition [ViewPosition])
(defclass [java_inherited_overloads] StaticTileLayerIntoPositionViewPosition [ViewPosition]
  (setv #^ Layer tiledLayer None)
  (setv #^ AllBinaryLayer layer None)
  (defn __init__ [self]
    (. (super) (__init__ 0 0 0))
    None)
  (defn getX [self]
    (return (- (java_super_call (super) "getX") (StaticTileLayerIntoPositionViewPosition.tiledLayer.getXP))))
  (defn getY [self]
    (return (- (java_super_call (super) "getY") (StaticTileLayerIntoPositionViewPosition.tiledLayer.getYP))))
  (defn getZ [self]
    (return (- (java_super_call (super) "getZ") (StaticTileLayerIntoPositionViewPosition.tiledLayer.getZP))))
  (defn [staticmethod] setTiledLayer [#^ AllBinaryTiledLayer tiledLayer]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (setv StaticTileLayerIntoPositionViewPosition.tiledLayer tiledLayer)
    None))

; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.Layer import Layer
; from org.allbinary.layer.NullLayer import NullLayer
(defn _StaticTileLayerIntoPositionViewPosition_tiledLayer []
  (import org.allbinary.layer.Layer [Layer])
  (import org.allbinary.layer.NullLayer [NullLayer])
  (return (NullLayer.getInstance)))

(lazy_static StaticTileLayerIntoPositionViewPosition "tiledLayer" _StaticTileLayerIntoPositionViewPosition_tiledLayer)
(defn _StaticTileLayerIntoPositionViewPosition_layer []
  (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
  (return AllBinaryLayer.NULL_ALLBINARY_LAYER))

(lazy_static StaticTileLayerIntoPositionViewPosition "layer" _StaticTileLayerIntoPositionViewPosition_layer)

