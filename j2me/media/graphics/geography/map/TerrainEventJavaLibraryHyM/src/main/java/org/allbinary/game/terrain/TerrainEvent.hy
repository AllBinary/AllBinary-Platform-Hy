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
; package org.allbinary.game.terrain
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
(defclass [java_inherited_overloads] TerrainEvent [AllBinaryEventObject]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "basicTerrainInfo" None))
    None)
  (defn _init_fields [self]
    (setv self.basicTerrainInfo BasicTerrainInfo.NULL_BASIC_TERRAIN_INFO)
    None)
  (defn __init__ [self #^ object basicTerrainInfo]
    (__class__._java_defaults self)
    (. (super) (__init__ basicTerrainInfo))
    (__class__._init_fields self)
    (self.setBasicTerrainInfo self.basicTerrainInfo)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "TerrainEvent: \n")
    (stringBuffer.append "LayerInterface: ")
    (stringBuffer.append (str self.basicTerrainInfo))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn getBasicTerrainInfo [self]
    (return self.basicTerrainInfo))
  (defn setBasicTerrainInfo [self #^ BasicTerrainInfo basicTerrainInfo]
    (setv self.basicTerrainInfo basicTerrainInfo)
    None)
  (defn setBasicTerrainInfoForCircularStaticPool [self #^ BasicTerrainInfo basicTerrainInfo]
    (setv self.basicTerrainInfo basicTerrainInfo)
    None))

; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
(import org.allbinary.game.terrain.BasicTerrainInfo [BasicTerrainInfo])

