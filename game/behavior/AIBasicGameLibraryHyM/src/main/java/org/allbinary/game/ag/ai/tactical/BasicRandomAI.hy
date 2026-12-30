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
; package org.allbinary.game.ag.ai.tactical
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.ai.BasicAI [BasicAI])
(defclass [java_inherited_overloads] BasicRandomAI [BasicAI]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "i_random" 0))
    (. (vars self) (setdefault "inputProbability" None))
    (. (vars self) (setdefault "visitor" None))
    (. (vars self) (setdefault "keyArray" None))
    (. (vars self) (setdefault "myRandomFactory" None))
    None)
  (defn _init_fields [self]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.rand.MyRandomFactory [MyRandomFactory])
    (setv self.i_random 0)
    (when (not-in "inputProbability" (vars self))
      (setv self.inputProbability None))
    (when (not-in "visitor" (vars self))
      (setv self.visitor None))
    (setv self.keyArray [Canvas.UP Canvas.DOWN Canvas.LEFT Canvas.RIGHT Canvas.KEY_NUM1 Canvas.KEY_NUM7 Canvas.KEY_NUM9])
    (setv self.myRandomFactory (MyRandomFactory.getInstance))
    None)
  (defn __init__ [self #^ AllBinaryLayer ownerLayerInterface #^ GameInput gameInput #^ InputProbability inputProbability #^ Visitor visitor]
    (__class__._java_defaults self)
    (import org.allbinary.game.ag.ai.InputProbability [InputProbability])
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.logic.util.visitor.Visitor [Visitor])
    (. (super) (__init__ ownerLayerInterface gameInput))
    (__class__._init_fields self)
    (setv self.inputProbability inputProbability)
    (setv self.visitor visitor)
    None)
  (defn processAI [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.time.GameTickTimeDelayHelperFactory [GameTickTimeDelayHelperFactory])
    (when (. (self.inputProbability.getTimeDelayHelper) (isTime (. (GameTickTimeDelayHelperFactory.getInstance) startTime)))
      (setv self.i_random (self.myRandomFactory.getAbsoluteNextInt (self.inputProbability.getMax)))
      (setv repeat False)
      (setv repeatLikelyhoodIntegerArray (self.inputProbability.getRepeatLikelyhoodIntegerArray))
      (when (and (!= (self.getLastKey) (- 1)) (>= (int (get repeatLikelyhoodIntegerArray (self.getLastKey))) self.i_random))
        (setv repeat True))
      (when (not repeat)
        (setv likelyhoodIntegerArray (self.inputProbability.getLikelyhoodIntegerArray))
        (setv self.i_random (self.myRandomFactory.getAbsoluteNextInt (self.inputProbability.getMax)))
        (setv size (len self.keyArray))
        (setv likelyhoodIntegerKeyArray None)
        (for [index (range 0 size)]
          (setv key (get self.keyArray index))
          (setv likelyhoodIntegerKeyArray (get likelyhoodIntegerArray key))
          (when (and (>= (len likelyhoodIntegerArray) key) (is-not (get likelyhoodIntegerKeyArray 0) None))
            (when (and (>= self.i_random (int (get likelyhoodIntegerKeyArray 0))) (< self.i_random (int (get likelyhoodIntegerKeyArray 1))))
              (self.setLastKey key)
              (break)))))
      (self.visitor.visit self))
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.game.ag.ai.InputProbability import InputProbability
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.util.visitor.Visitor import Visitor
; from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory

