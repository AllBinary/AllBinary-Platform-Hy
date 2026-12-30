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
(import org.allbinary.view.ViewPosition [ViewPosition])
(defclass [java_inherited_overloads] TileLayerPositionIntoViewPosition [ViewPosition]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "tiledLayer" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.layer.NullLayer [NullLayer])
    (setv self.tiledLayer (NullLayer.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__ 0 0 0))
    (__class__._init_fields self)
    None)
  (defn getX [self]
    (return (- (java_super_call (super) "getX") (self.tiledLayer.getXP))))
  (defn getY [self]
    (return (- (java_super_call (super) "getY") (self.tiledLayer.getYP))))
  (defn getZ [self]
    (return (- (java_super_call (super) "getZ") (self.tiledLayer.getZP))))
  (defn setTiledLayer [self #^ AllBinaryTiledLayer tiledLayer]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (setv self.tiledLayer tiledLayer)
    None))

; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.layer.Layer import Layer
; from org.allbinary.layer.NullLayer import NullLayer

