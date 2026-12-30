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
; package org.allbinary.layer.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
(defclass [java_inherited_overloads] LayerManagerEvent [AllBinaryEventObject]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "layerInterface" None))
    (. (vars self) (setdefault "crud" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv self.layerInterface AllBinaryLayer.NULL_ALLBINARY_LAYER)
    (when (not-in "crud" (vars self))
      (setv self.crud None))
    None)
  (defn __init__ [self #^ LayerManager layerManager #^ str crud]
    (__class__._java_defaults self)
    (import org.allbinary.layer.LayerManager [LayerManager])
    (. (super) (__init__ layerManager))
    (__class__._init_fields self)
    (setv self.crud crud)
    None)
  (defn getLayerInterface [self]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (return self.layerInterface))
  (defn setLayerInterface [self #^ AllBinaryLayer layerInterface]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv self.layerInterface layerInterface)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "LayerManagerEvent: \n")
    (stringBuffer.append "LayerInterface: ")
    (stringBuffer.append (str (self.getLayerInterface)))
    (stringBuffer.append "\nCRUD: ")
    (stringBuffer.append self.crud)
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.LayerManager import LayerManager
; from org.allbinary.logic.string.StringMaker import StringMaker

