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
; package org.allbinary.game.ag.ai
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.ai.BasicAI [BasicAI])
(defclass [java_inherited_overloads] SpinnerAI [BasicAI]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "isEven" False))
    (. (vars self) (setdefault "direction" None))
    None)
  (defn _init_fields [self]
    (when (not-in "isEven" (vars self))
      (setv self.isEven False))
    (when (not-in "direction" (vars self))
      (setv self.direction None))
    None)
  (defn __init__ [self #^ (get list int) direction #^ AllBinaryLayer ownerLayerInterface #^ GameInput gameInput]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (. (super) (__init__ ownerLayerInterface gameInput))
    (__class__._init_fields self)
    (setv self.direction direction)
    None)
  (defn processAI [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (if self.isEven
      (do
        (java_super_call (super) "processKeyAI" (get self.direction 0))
        (setv self.isEven False))
      (do
        (java_super_call (super) "processKeyAI" Canvas.KEY_NUM1)
        (setv self.isEven True)))
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager

