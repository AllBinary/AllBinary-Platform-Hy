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
; package org.allbinary.media.graphics.geography.map.platform
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_equals])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory [GeographicMapCellTypeFactory])
(defclass [java_inherited_overloads] BasicPlatormGeographicMapCellTypeFactory [GeographicMapCellTypeFactory]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "enumerationUtil" None))
    (. (vars self) (setdefault "BLOCK_CELL_TYPE" None))
    (. (vars self) (setdefault "JUMP_THRU_CELL_TYPE" None))
    (. (vars self) (setdefault "LADDER_CELL_TYPE" None))
    (. (vars self) (setdefault "maxTileId" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.util.EnumerationUtil [EnumerationUtil])
    (setv self.enumerationUtil (EnumerationUtil.getInstance))
    (when (not-in "BLOCK_CELL_TYPE" (vars self))
      (setv self.BLOCK_CELL_TYPE None))
    (when (not-in "JUMP_THRU_CELL_TYPE" (vars self))
      (setv self.JUMP_THRU_CELL_TYPE None))
    (when (not-in "LADDER_CELL_TYPE" (vars self))
      (setv self.LADDER_CELL_TYPE None))
    (when (not-in "maxTileId" (vars self))
      (setv self.maxTileId 0))
    None)
  (defn __init__ [self #^ (get ABHashtable #(object object)) tileTypeToTileIdsMap #^ int maxTileId]
    (__class__._java_defaults self)
    (import org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellType [BasicPlatormGeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.platform.BasicPlatormGeographicMapCellType [BasicPlatormGeographicMapCellType])
    (import java.util.Enumeration [Enumeration])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv commonStrings (CommonStrings.getInstance))
    (self.logUtil.putF commonStrings.START self commonStrings.INIT)
    (setv self.maxTileId maxTileId)
    (GeographicMapCellType 0 0)
    (setv BLOCK_CELL_TYPE (BasicPlatormGeographicMapCellType.createType 1))
    (setv JUMP_THRU_CELL_TYPE BLOCK_CELL_TYPE)
    (setv LADDER_CELL_TYPE BLOCK_CELL_TYPE)
    (setv PLATFORM "Platform")
    (setv JUMP_TRHU "JumpThru")
    (setv LADDER "Ladder")
    (setv enumeration (tileTypeToTileIdsMap.keys))
    (setv idsWithTypeList None)
    (setv key None)
    (setv basicPlatormGeographicMapCellType None)
    (while (self.enumerationUtil.hasMoreElements enumeration)
      (setv key (self.enumerationUtil.nextElement enumeration))
      (self.logUtil.putF key self commonStrings.INIT)
      (setv idsWithTypeList (tileTypeToTileIdsMap.get key))
      (setv basicPlatormGeographicMapCellType (BasicPlatormGeographicMapCellType idsWithTypeList))
      (when (java_equals key PLATFORM)
        (setv BLOCK_CELL_TYPE basicPlatormGeographicMapCellType))
      (when (java_equals key JUMP_TRHU)
        (setv JUMP_THRU_CELL_TYPE basicPlatormGeographicMapCellType))
      (when (java_equals key LADDER)
        (setv LADDER_CELL_TYPE basicPlatormGeographicMapCellType)))
    (setv self.BLOCK_CELL_TYPE BLOCK_CELL_TYPE)
    (setv self.JUMP_THRU_CELL_TYPE JUMP_THRU_CELL_TYPE)
    (setv self.LADDER_CELL_TYPE LADDER_CELL_TYPE)
    (GeographicMapCellType (if (and (<= (setx _jw (- self.maxTileId 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 0)
    (GeographicMapCellType (if (and (<= (setx _jw (- self.maxTileId 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 0)
    None)
  (defn getStartType [self]
    (return (if (and (<= (setx _jw (- self.maxTileId 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn getEndType [self]
    (return (if (and (<= (setx _jw (- self.maxTileId 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn getEmptyType [self]
    (return 0))
  (defn isPath [self #^ GeographicMapCellType cellType]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (when (= (cellType.getType) 0)
      (return True))
    (return False)))

; from java.util.Enumeration import Enumeration
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.EnumerationUtil import EnumerationUtil

