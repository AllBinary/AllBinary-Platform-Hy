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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.paint.PaintableInterface [PaintableInterface])
(import org.allbinary.layer.Layer [Layer])
(import org.allbinary.layer.NamedInterface [NamedInterface])
(defclass [java_inherited_overloads] AllBinaryTiledLayer [#* (java_bases Layer NamedInterface PaintableInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "cellWidth" 0))
    (. (vars self) (setdefault "cellHeight" 0))
    (. (vars self) (setdefault "halfWidth" 0))
    (. (vars self) (setdefault "halfHeight" 0))
    (. (vars self) (setdefault "halfCellWidth" 0))
    (. (vars self) (setdefault "halfCellHeight" 0))
    (. (vars self) (setdefault "dataId" None))
    None)
  (defn _init_fields [self]
    (when (not-in "cellWidth" (vars self))
      (setv self.cellWidth 0))
    (when (not-in "cellHeight" (vars self))
      (setv self.cellHeight 0))
    (when (not-in "halfWidth" (vars self))
      (setv self.halfWidth 0))
    (when (not-in "halfHeight" (vars self))
      (setv self.halfHeight 0))
    (when (not-in "halfCellWidth" (vars self))
      (setv self.halfCellWidth 0))
    (when (not-in "halfCellHeight" (vars self))
      (setv self.halfCellHeight 0))
    (when (not-in "dataId" (vars self))
      (setv self.dataId None))
    None)
  (defn __init__ [self #^ int dataId #^ int width #^ int height #^ int cellWidth #^ int cellHeight]
    (__class__._java_defaults self)
    (. (super) (__init__ 0 0))
    (__class__._init_fields self)
    (setv self.dataId dataId)
    (self.setLayerWidth width)
    (self.setLayerHeight height)
    (java_super_call (super) "setPosition" 0 0 0)
    (setv self.cellWidth cellWidth)
    (setv self.cellHeight cellHeight)
    (setv self.halfWidth (>> (self.getWidth) 1))
    (setv self.halfHeight (>> (self.getHeight) 1))
    (setv self.halfCellWidth (>> (int cellWidth) (& (int 1) 31)))
    (setv self.halfCellHeight (>> (int cellHeight) (& (int 1) 31)))
    None)
  (defn setCells [self #^ (get list (get list int)) mapTwoDArray]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "Start: r: ")
    (stringBuffer.appendint (len mapTwoDArray))
    (stringBuffer.append " c: ")
    (stringBuffer.appendint (len (get mapTwoDArray 0)))
    (stringBuffer.append " rows: ")
    (stringBuffer.appendint (self.getRows))
    (stringBuffer.append " columns: ")
    (stringBuffer.appendint (self.getColumns))
    (self.logUtil.putF (str stringBuffer) self "setCells")
    (setv rows (self.getRows))
    (setv columns (self.getColumns))
    (for [col (range 0 columns)]
      (for [row (range 0 rows)]
        (self.setCell col row (get (get mapTwoDArray row) col))))
    None)
  (defn updateCells [self #^ (get list (get list int)) mapTwoDArray #^ int fromTileId #^ int toTileId]
    (setv rows (self.getRows))
    (setv columns (self.getColumns))
    (for [col (range 0 columns)]
      (for [row (range 0 rows)]
        (when (= fromTileId (get (get mapTwoDArray row) col))
          (setv (get (get mapTwoDArray row) col) toTileId)
          (self.setCell col row (get (get mapTwoDArray row) col)))))
    None)
  (defn getName [self]
    (return (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self)))))
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn paintThreed [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn getX2 [self]
    (return (+ self.x (self.getWidth))))
  (defn getY2 [self]
    (return (+ self.y (self.getHeight))))
  (defn getZ2 [self]
    (return (int (+ self.z (self.getDepth)))))
  (defn getCellWidth [self]
    (return self.cellWidth))
  (defn getCellHeight [self]
    (return self.cellHeight))
  (defn getCell [self #^ int col #^ int row]
    (return (- 1)))
  (defn getColumns [self]
    (return (- 1)))
  (defn getRows [self]
    (return (- 1)))
  (defn setCell [self #^ int col #^ int row #^ int tileIndex]
    None)
  (defn getHalfWidth [self]
    (return self.halfWidth))
  (defn getHalfHeight [self]
    (return self.halfHeight))
  (defn getDataId [self]
    (return self.dataId))
  (defn getHalfCellWidth [self]
    (return self.halfCellWidth))
  (defn getHalfCellHeight [self]
    (return self.halfCellHeight))
  (defn isOnTileLayer [self #^ int column #^ int row]
    (if (and (> (self.getColumns) column) (> (self.getRows) row) (>= row 0) (>= column 0))
      (return True)
      (return False))
    None)
  (defn getAnimatedTile [self #^ int animationTileIndex]
    (return animationTileIndex)))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings

