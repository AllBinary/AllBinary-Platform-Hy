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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass LayerPlacer []
  (defn _init_fields [self]
    (import org.allbinary.util.EnumerationUtil [EnumerationUtil])
    (setv self.enumerationUtil (EnumerationUtil.getInstance))
    (when (not-in "layerInterfaceVisitor" (vars self))
      (setv self.layerInterfaceVisitor None))
    (when (not-in "dimension" (vars self))
      (setv self.dimension None))
    None)
  (defn __init__ [self #^ LayerInterfaceVisitor layerInterfaceVisitor #^ GPoint dimension]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.layer.LayerInterfaceVisitor [LayerInterfaceVisitor])
    (__class__._init_fields self)
    (setv self.layerInterfaceVisitor layerInterfaceVisitor)
    (setv self.dimension dimension)
    None)
  (defn processList [self #^ BasicArrayList list_]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv size (list_.size))
    (setv layerPlacementInterface None)
    (for [index (range 0 size)]
      (setv layerPlacementInterface (get list_.objectArray index))
      (self.process layerPlacementInterface))
    None)
  (defn process [self #^ LayerPlacementInterface layerPlacementInterface]
    (import java.util.Enumeration [Enumeration])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.layer.LayerInterfaceFactory [LayerInterfaceFactory])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv relativePoint (self.getPoint layerPlacementInterface))
    (setv layerInterfaceFactory (LayerInterfaceFactory.getInstance))
    (setv hashtable (layerPlacementInterface.getInstance))
    (setv enumeration (hashtable.keys))
    (setv point None)
    (setv layerHashtable None)
    (setv x 0)
    (setv y 0)
    (setv z 0)
    (setv layerInterface None)
    (while (self.enumerationUtil.hasMoreElements enumeration)
      (setv point (self.enumerationUtil.nextElement enumeration))
      (setv layerHashtable (hashtable.get point))
      (setv x (+ (point.getX) (relativePoint.getX)))
      (setv y (+ (point.getY) (relativePoint.getY)))
      (setv z (+ (point.getZ) (relativePoint.getZ)))
      (setv layerInterface (layerInterfaceFactory.getNexInstance layerHashtable x y z))
      (self.layerInterfaceVisitor.visit layerInterface))
    None)
  (defn getPoint [self #^ LayerPlacementInterface layerPlacementInterface]
    (import org.allbinary.game.layer.LayerPlacementTypeFactory [LayerPlacementTypeFactory])
    (import org.allbinary.game.layer.LayerPlacementTypeFactory [LayerPlacementTypeFactory])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (setv pointFactory (PointFactory.getInstance))
    (setv layerPlacementType (layerPlacementInterface.getLayerType))
    (cond
      (is layerPlacementType (. (LayerPlacementTypeFactory.getInstance) MAP))
        (do
          (setv width (layerPlacementInterface.getWidth))
          (setv height (layerPlacementInterface.getHeight))
          (setv x (java_divide (- (self.dimension.getX) width) 2))
          (setv y (java_divide (- (self.dimension.getY) height) 2))
          (return (pointFactory.createXY x y)))
      (is layerPlacementType (. (LayerPlacementTypeFactory.getInstance) UP))
        (do
          (setv width (layerPlacementInterface.getWidth))
          (setv height (layerPlacementInterface.getHeight))
          (setv x (java_divide (- (self.dimension.getX) width) 2))
          (setv y (if (and (<= (setx _jw (- height)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
          (return (pointFactory.createXY x y)))
      True
        (raise (Exception "PlacementType Not Recognized")))
    None))

; from java.util.Enumeration import Enumeration
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.LayerInterfaceFactory import LayerInterfaceFactory
; from org.allbinary.layer.LayerInterfaceVisitor import LayerInterfaceVisitor
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.EnumerationUtil import EnumerationUtil

