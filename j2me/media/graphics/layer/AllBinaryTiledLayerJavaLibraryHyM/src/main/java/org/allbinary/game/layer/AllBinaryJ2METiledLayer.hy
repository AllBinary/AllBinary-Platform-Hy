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
(import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
(defclass [java_inherited_overloads] AllBinaryJ2METiledLayer [AllBinaryTiledLayer]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "tiledLayerP" None))
    (. (vars self) (setdefault "debugColor" 0))
    (. (vars self) (setdefault "font2" None))
    None)
  (defn _init_fields [self]
    (import javax.microedition.lcdui.Font [Font])
    (when (not-in "tiledLayerP" (vars self))
      (setv self.tiledLayerP None))
    (when (not-in "debugColor" (vars self))
      (setv self.debugColor 0))
    (setv self.font2 (Font.getFont Font.FACE_SYSTEM Font.STYLE_PLAIN 4))
    None)
  (defn __init__ [self #^ int dataId #^ TiledLayer tiledLayer #^ (get list (get list int)) mapTwoDArray #^ int debugColor]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.game.TiledLayer [TiledLayer])
    (. (super) (__init__ dataId (tiledLayer.getWidth) (tiledLayer.getHeight) (tiledLayer.getCellWidth) (tiledLayer.getCellHeight)))
    (__class__._init_fields self)
    (setv self.tiledLayerP tiledLayer)
    (setv self.debugColor debugColor)
    (self.setCells mapTwoDArray)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.tiledLayerP.paint graphics)
    None)
  (defn paintDebug [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv font (graphics.getFont))
    (graphics.setFont self.font2)
    (graphics.setColor self.debugColor)
    (setv x (self.tiledLayerP.getX))
    (setv y (self.tiledLayerP.getY))
    (setv firstColumn 0)
    (setv firstRow 0)
    (setv totalColumns (self.tiledLayerP.getColumns))
    (setv totalRows (self.tiledLayerP.getRows))
    (setv x0 x)
    (setv tile 0)
    (setv tileHeight (self.tiledLayerP.getCellHeight))
    (setv tileWidth (self.tiledLayerP.getCellWidth))
    (setv commonSeps (CommonSeps.getInstance))
    (setv stringMaker (StringMaker))
    (setv rowIndex firstRow)
    (while (< rowIndex totalRows)
      (setv x x0)
      (setv columnIndex firstColumn)
      (while (< columnIndex totalColumns)
        (setv tile (self.tiledLayerP.getCell columnIndex rowIndex))
        (when (< tile 0)
          (setv tile (self.tiledLayerP.getAnimatedTile tile)))
        (when (= tile 0)
          (+= columnIndex 1)
          (+= x tileWidth)
          (continue))
        (setv tile (if (!= tile (- 2147483648)) (- tile 1) 2147483647))
        (stringMaker.delete 0 (stringMaker.length))
        (graphics.drawString (str (. (stringMaker.appendint columnIndex) (append commonSeps.COMMA) (appendint rowIndex) (append commonSeps.COLON) (appendint tile))) (if (and (<= (setx _jw (+ x 5)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ y 10)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 0)
        (+= columnIndex 1)
        (+= x tileWidth))
      (+= rowIndex 1)
      (+= y tileHeight))
    (graphics.setFont font)
    None)
  (defn moveDXY [self #^ int dx #^ int dy]
    (self.tiledLayerP.move dx dy)
    (java_super_call (super) "moveDXY" (if (and (<= (setx _jw (- dx)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (- dy)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    None)
  (defn setPosition [self #^ int x #^ int y #^ int z]
    (self.tiledLayerP.setPosition x y)
    (java_super_call (super) "setPosition" (if (and (<= (setx _jw (- x)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (- y)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) z)
    None)
  (defn getTiledLayer [self]
    (import javax.microedition.lcdui.game.TiledLayer [TiledLayer])
    (return self.tiledLayerP))
  (defn getCellWidth [self]
    (return (self.tiledLayerP.getCellWidth)))
  (defn getCellHeight [self]
    (return (self.tiledLayerP.getCellHeight)))
  (defn getCell [self #^ int col #^ int row]
    (return (self.tiledLayerP.getCell col row)))
  (defn getColumns [self]
    (return (self.tiledLayerP.getColumns)))
  (defn getRows [self]
    (return (self.tiledLayerP.getRows)))
  (defn setCell [self #^ int col #^ int row #^ int index]
    (self.tiledLayerP.setCell col row index)
    None)
  (defn getAnimatedTile [self #^ int animationTileIndex]
    (return (self.tiledLayerP.getAnimatedTile animationTileIndex))))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.game.TiledLayer import TiledLayer
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.logic.string.StringMaker import StringMaker

