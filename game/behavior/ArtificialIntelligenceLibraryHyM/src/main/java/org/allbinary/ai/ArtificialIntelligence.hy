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
; package org.allbinary.ai
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.ai.ArtificialIntelligenceInterface [ArtificialIntelligenceInterface])
(defclass ArtificialIntelligence [ArtificialIntelligenceInterface]
  (setv #^ int AI_ID 2)
  (setv #^ ArtificialIntelligence instance None)
  (defn [staticmethod] getInstance []
    (return ArtificialIntelligence.instance))
  (defn __init__ [self]
    None)
  (defn processAI [self #^ AllBinaryLayerManager layerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None)
  (defn getId [self]
    (return 1)))

; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
(defn _ArtificialIntelligence_instance []
  (return (ArtificialIntelligence)))

(lazy_static ArtificialIntelligence "instance" _ArtificialIntelligence_instance)

