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
; package org.allbinary.game.tracking
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
(defclass [java_inherited_overloads] TrackingEvent [AllBinaryEventObject]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "layerInterface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv self.layerInterface AllBinaryLayer.NULL_ALLBINARY_LAYER)
    None)
  (defn __init__ [self #^ object allBinaryLayerInterface]
    (__class__._java_defaults self)
    (import org.allbinary.game.tracking.TrackingEventHandler [TrackingEventHandler])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (. (super) (__init__ allBinaryLayerInterface))
    (__class__._init_fields self)
    (when (is-not allBinaryLayerInterface (TrackingEventHandler.getInstance))
      (self.setLayerInterface allBinaryLayerInterface))
    None)
  (defn init [self #^ object anyType]
    (self.setSource anyType)
    None)
  (defn getLayerInterface [self]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (return self.layerInterface))
  (defn setLayerInterface [self #^ AllBinaryLayer layerInterface]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv self.layerInterface layerInterface)
    None)
  (defn setLayerInterfaceForCircularStaticPool [self #^ AllBinaryLayer layerInterface]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv self.layerInterface layerInterface)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "TrackingEvent: \n")
    (stringBuffer.append "LayerInterface: ")
    (stringBuffer.append (str self.layerInterface))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.logic.string.StringMaker import StringMaker

