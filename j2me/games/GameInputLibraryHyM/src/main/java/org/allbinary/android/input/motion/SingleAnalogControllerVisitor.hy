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
(defclass [java_inherited_overloads] SingleAnalogControllerVisitor [AnalogControllerVisitor]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "playerInputId" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "playerInputId" (vars self))
      (setv self.playerInputId 0))
    None)
  (defn __init__ [self #^ int playerInputId]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.playerInputId playerInputId)
    None)
  (defn process [self #^ AllBinaryLayerManager allbinaryLayerManager #^ AnalogLocationInputProcessor analogLocationInputProcessor]
    (import org.allbinary.game.input.analog.AnalogLocationInput [AnalogLocationInput])
    (import org.allbinary.game.input.analog.AnalogLocationInputFactory [AnalogLocationInputFactory])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (setv analogLocationInput (. (AnalogLocationInputFactory.getInstance) (getInstanceForPlayer self.playerInputId)))
    (analogLocationInputProcessor.process allbinaryLayerManager analogLocationInput)
    None))

; from org.allbinary.game.input.analog.AnalogLocationInput import AnalogLocationInput
; from org.allbinary.game.input.analog.AnalogLocationInputFactory import AnalogLocationInputFactory
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager

