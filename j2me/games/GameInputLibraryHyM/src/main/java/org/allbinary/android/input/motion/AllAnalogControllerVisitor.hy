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
; package org.allbinary.android.input.motion
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.android.input.motion.AnalogControllerVisitor [AnalogControllerVisitor])
(defclass [java_inherited_overloads] AllAnalogControllerVisitor [AnalogControllerVisitor]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn process [self #^ AllBinaryLayerManager allbinaryLayerManager #^ AnalogLocationInputProcessor analogLocationInputProcessor]
    (import org.allbinary.game.input.analog.AnalogLocationInput [AnalogLocationInput])
    (import org.allbinary.game.input.analog.AnalogLocationInputFactory [AnalogLocationInputFactory])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv analogLocationInputList (. (AnalogLocationInputFactory.getInstance) (getList)))
    (setv analogLocationInput None)
    (for [index (range (if (and (<= (setx _jw (- (analogLocationInputList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv analogLocationInput (analogLocationInputList.get index))
      (analogLocationInputProcessor.process allbinaryLayerManager analogLocationInput))
    None))

; from org.allbinary.game.input.analog.AnalogLocationInput import AnalogLocationInput
; from org.allbinary.game.input.analog.AnalogLocationInputFactory import AnalogLocationInputFactory
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.util.BasicArrayList import BasicArrayList

