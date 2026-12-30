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
; package org.allbinary.media.graphics.geography.map.topview
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_equals])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory [GeographicMapCellTypeFactory])
(defclass [java_inherited_overloads] BasicTopViewGeographicMapCellTypeFactory [GeographicMapCellTypeFactory]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "BLOCK_CELL_TYPE" None))
    (. (vars self) (setdefault "OFF_MAP_CELL_TYPE" None))
    (. (vars self) (setdefault "FLOOR_CELL_TYPE" None))
    (. (vars self) (setdefault "DOOR_CELL_TYPE" None))
    (. (vars self) (setdefault "STAIRS_UP_CELL_TYPE" None))
    (. (vars self) (setdefault "STAIRS_DOWN_CELL_TYPE" None))
    (. (vars self) (setdefault "OTHER_CELL_TYPE" None))
    (. (vars self) (setdefault "maxTileId" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "BLOCK_CELL_TYPE" (vars self))
      (setv self.BLOCK_CELL_TYPE None))
    (when (not-in "OFF_MAP_CELL_TYPE" (vars self))
      (setv self.OFF_MAP_CELL_TYPE None))
    (when (not-in "FLOOR_CELL_TYPE" (vars self))
      (setv self.FLOOR_CELL_TYPE None))
    (when (not-in "DOOR_CELL_TYPE" (vars self))
      (setv self.DOOR_CELL_TYPE None))
    (when (not-in "STAIRS_UP_CELL_TYPE" (vars self))
      (setv self.STAIRS_UP_CELL_TYPE None))
    (when (not-in "STAIRS_DOWN_CELL_TYPE" (vars self))
      (setv self.STAIRS_DOWN_CELL_TYPE None))
    (when (not-in "OTHER_CELL_TYPE" (vars self))
      (setv self.OTHER_CELL_TYPE None))
    (when (not-in "maxTileId" (vars self))
      (setv self.maxTileId 0))
    None)
  (defn __init__ [self #^ (get ABHashtable #(object object)) tileTypeToTileIdsMap #^ int maxTileId]
    (__class__._java_defaults self)
    (import org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapStrings [BasicTopViewGeographicMapStrings])
    (import org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellType [BasicTopViewGeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellType [BasicTopViewGeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellType [BasicTopViewGeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellType [BasicTopViewGeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellType [BasicTopViewGeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellType [BasicTopViewGeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellType [BasicTopViewGeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellType [BasicTopViewGeographicMapCellType])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType [RaceTrackGeographicMapCellType])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.HashtableUtil [HashtableUtil])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv commonStrings (CommonStrings.getInstance))
    (self.logUtil.putF commonStrings.START self commonStrings.CONSTRUCTOR)
    (setv self.maxTileId maxTileId)
    (setv basicTopViewGeographicMapStrings (BasicTopViewGeographicMapStrings.getInstance))
    (setv geographicMapCellTypeFactory (GeographicMapCellTypeFactory.getInstance))
    (setv geographicMapCellTypeArray (geographicMapCellTypeFactory.getGeographicMapCellTypeArray))
    (setv type_ 0)
    (if (is (get geographicMapCellTypeArray type_) None)
      (RaceTrackGeographicMapCellType (. (CommonStrings.getInstance) UNKNOWN) type_ 999 0)
      None)
    (setv BLOCK_CELL_TYPE (BasicTopViewGeographicMapCellType.createType basicTopViewGeographicMapStrings.DEFAULT 1 1))
    (setv OFF_MAP_CELL_TYPE BLOCK_CELL_TYPE)
    (setv FLOOR_CELL_TYPE BLOCK_CELL_TYPE)
    (setv DOOR_CELL_TYPE BLOCK_CELL_TYPE)
    (setv STAIRS_UP_CELL_TYPE BLOCK_CELL_TYPE)
    (setv STAIRS_DOWN_CELL_TYPE BLOCK_CELL_TYPE)
    (setv OTHER_CELL_TYPE BLOCK_CELL_TYPE)
    (setv keyArray (. (HashtableUtil.getInstance) (getKeysAsArray tileTypeToTileIdsMap)))
    (setv size (len keyArray))
    (setv idsWithTypeList None)
    (setv key None)
    (setv basicPlatormGeographicMapCellType None)
    (for [index (range 0 size)]
      (setv key (get keyArray index))
      (setv idsWithTypeList (tileTypeToTileIdsMap.get key))
      (cond
        (java_equals key basicTopViewGeographicMapStrings.WALL)
          (do
            (setv basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType basicTopViewGeographicMapStrings.WALL idsWithTypeList 1000))
            (setv BLOCK_CELL_TYPE basicPlatormGeographicMapCellType))
        (java_equals key basicTopViewGeographicMapStrings.OFF_MAP)
          (do
            (setv basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType basicTopViewGeographicMapStrings.OFF_MAP idsWithTypeList 1001))
            (setv OFF_MAP_CELL_TYPE basicPlatormGeographicMapCellType))
        (java_equals key basicTopViewGeographicMapStrings.FLOOR)
          (do
            (setv basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType basicTopViewGeographicMapStrings.FLOOR idsWithTypeList 1))
            (setv FLOOR_CELL_TYPE basicPlatormGeographicMapCellType))
        (java_equals key basicTopViewGeographicMapStrings.DOOR)
          (do
            (setv basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType basicTopViewGeographicMapStrings.DOOR idsWithTypeList 1))
            (setv DOOR_CELL_TYPE basicPlatormGeographicMapCellType))
        (java_equals key basicTopViewGeographicMapStrings.STAIRS_UP)
          (do
            (setv basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType basicTopViewGeographicMapStrings.STAIRS_UP idsWithTypeList 1))
            (setv STAIRS_UP_CELL_TYPE basicPlatormGeographicMapCellType))
        (java_equals key basicTopViewGeographicMapStrings.STAIRS_DOWN)
          (do
            (setv basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType basicTopViewGeographicMapStrings.STAIRS_DOWN idsWithTypeList 1))
            (setv STAIRS_DOWN_CELL_TYPE basicPlatormGeographicMapCellType))
        (java_equals key basicTopViewGeographicMapStrings.OTHER)
          (do
            (setv basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType basicTopViewGeographicMapStrings.OTHER idsWithTypeList 1))
            (setv OTHER_CELL_TYPE basicPlatormGeographicMapCellType))))
    (setv self.BLOCK_CELL_TYPE BLOCK_CELL_TYPE)
    (setv self.OFF_MAP_CELL_TYPE OFF_MAP_CELL_TYPE)
    (setv self.FLOOR_CELL_TYPE FLOOR_CELL_TYPE)
    (setv self.DOOR_CELL_TYPE DOOR_CELL_TYPE)
    (setv self.STAIRS_UP_CELL_TYPE STAIRS_UP_CELL_TYPE)
    (setv self.STAIRS_DOWN_CELL_TYPE STAIRS_DOWN_CELL_TYPE)
    (setv self.OTHER_CELL_TYPE OTHER_CELL_TYPE)
    (setv type_ (if (and (<= (setx _jw (- self.maxTileId 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (if (is (get geographicMapCellTypeArray type_) None)
      (RaceTrackGeographicMapCellType commonStrings.START type_ 1 0)
      None)
    (setv type_ (if (and (<= (setx _jw (- self.maxTileId 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (if (is (get geographicMapCellTypeArray type_) None)
      (RaceTrackGeographicMapCellType commonStrings.START type_ 1 0)
      None)
    None)
  (defn getStartType [self]
    (return (if (and (<= (setx _jw (- self.maxTileId 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn getEndType [self]
    (return (if (and (<= (setx _jw (- self.maxTileId 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn getEmptyType [self]
    (return (get (self.FLOOR_CELL_TYPE.getTypes) 0)))
  (defn isPath [self #^ GeographicMapCellType cellType]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (when (self.FLOOR_CELL_TYPE.isType cellType)
      (return True))
    (return False))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (return (str (. (StringMaker) (append "key: WALL/BLOCK_CELL_TYPE: ") (append (str self.BLOCK_CELL_TYPE)) (append "key: FLOOR_CELL_TYPE: ") (append (str self.FLOOR_CELL_TYPE)) (append "key: OTHER_CELL_TYPE: ") (append (str self.OTHER_CELL_TYPE)) (append "key: OFF_MAP_CELL_TYPE: ") (append (str self.OFF_MAP_CELL_TYPE)) (append "key: DOOR_CELL_TYPE: ") (append (str self.DOOR_CELL_TYPE)) (append "key: STAIRS_DOWN_CELL_TYPE: ") (append (str self.STAIRS_DOWN_CELL_TYPE)) (append "key: STAIRS_UP_CELL_TYPE: ") (append (str self.STAIRS_UP_CELL_TYPE))))))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType import RaceTrackGeographicMapCellType
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.HashtableUtil import HashtableUtil

