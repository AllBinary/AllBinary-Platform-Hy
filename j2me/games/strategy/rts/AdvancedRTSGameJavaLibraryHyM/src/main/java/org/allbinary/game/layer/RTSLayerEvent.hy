; 
; AllBinary Open License Version 1 
; Copyright (c) 2002 AllBinary 
;  
; By agreeing to this license you and any business entity you represent are 
; legally bound to the AllBinary Open License Version 1 legal agreement. 
;  
; You may obtain the AllBinary Open License Version 1 legal agreement from 
; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;  
; Created By: Travis Berthelot  
; Generated Code Do Not Modify
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
(defclass [java_inherited_overloads] RTSLayerEvent [AllBinaryEventObject]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "rtsLayer" None))
    None)
  (defn _init_fields [self]
    (setv self.rtsLayer NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
    None)
  (defn __init__ [self #^ PathFindingLayerInterface rtsLayer]
    (__class__._java_defaults self)
    (. (super) (__init__ rtsLayer))
    (__class__._init_fields self)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "RTSLayerEvent: \n")
    (stringBuffer.append "RTSLayer: ")
    (stringBuffer.append (str (self.getRtsLayer)))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn getRtsLayer [self]
    (return self.rtsLayer))
  (defn setRtsLayer [self #^ PathFindingLayerInterface rtsLayer]
    (setv self.rtsLayer rtsLayer)
    None))

; from org.allbinary.logic.string.StringMaker import StringMaker
(import org.allbinary.game.layer.NullPathFindingLayer [NullPathFindingLayer])

