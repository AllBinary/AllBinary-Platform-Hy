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
(defclass BasicProbabilityAIDataFactory []
  (defn getInstance [self]
    (import org.allbinary.game.ag.ai.InputProbability [InputProbability])
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.time.NoTimeDelayHelper [NoTimeDelayHelper])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv likelyhoodIntegerArray (lfor _ (range (+ Canvas.KEY_NUM9 1)) (* [None] 2)))
    (setv smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
    (setv (get (get likelyhoodIntegerArray Canvas.UP) 0) (smallIntegerSingletonFactory.getAt 0))
    (setv (get (get likelyhoodIntegerArray Canvas.UP) 1) (smallIntegerSingletonFactory.getAt 10))
    (setv (get (get likelyhoodIntegerArray Canvas.DOWN) 0) (smallIntegerSingletonFactory.getAt 10))
    (setv (get (get likelyhoodIntegerArray Canvas.DOWN) 1) (smallIntegerSingletonFactory.getAt 14))
    (setv (get (get likelyhoodIntegerArray Canvas.LEFT) 0) (smallIntegerSingletonFactory.getAt 14))
    (setv (get (get likelyhoodIntegerArray Canvas.LEFT) 1) (smallIntegerSingletonFactory.getAt 18))
    (setv (get (get likelyhoodIntegerArray Canvas.RIGHT) 0) (smallIntegerSingletonFactory.getAt 18))
    (setv (get (get likelyhoodIntegerArray Canvas.RIGHT) 1) (smallIntegerSingletonFactory.getAt 22))
    (setv (get (get likelyhoodIntegerArray Canvas.KEY_NUM7) 0) (smallIntegerSingletonFactory.getAt 22))
    (setv (get (get likelyhoodIntegerArray Canvas.KEY_NUM7) 1) (smallIntegerSingletonFactory.getAt 26))
    (setv (get (get likelyhoodIntegerArray Canvas.KEY_NUM9) 0) (smallIntegerSingletonFactory.getAt 26))
    (setv (get (get likelyhoodIntegerArray Canvas.KEY_NUM9) 1) (smallIntegerSingletonFactory.getAt 30))
    (setv (get (get likelyhoodIntegerArray Canvas.KEY_NUM1) 0) (smallIntegerSingletonFactory.getAt 30))
    (setv (get (get likelyhoodIntegerArray Canvas.KEY_NUM1) 1) (smallIntegerSingletonFactory.getAt 40))
    (setv repeatLikelyhoodIntegerArray (* [None] (+ Canvas.KEY_NUM9 1)))
    (setv (get repeatLikelyhoodIntegerArray Canvas.UP) (smallIntegerSingletonFactory.getAt 0))
    (setv (get repeatLikelyhoodIntegerArray Canvas.DOWN) (smallIntegerSingletonFactory.getAt 0))
    (setv (get repeatLikelyhoodIntegerArray Canvas.LEFT) (smallIntegerSingletonFactory.getAt 0))
    (setv (get repeatLikelyhoodIntegerArray Canvas.RIGHT) (smallIntegerSingletonFactory.getAt 0))
    (setv (get repeatLikelyhoodIntegerArray Canvas.KEY_NUM7) (smallIntegerSingletonFactory.getAt 0))
    (setv (get repeatLikelyhoodIntegerArray Canvas.KEY_NUM9) (smallIntegerSingletonFactory.getAt 0))
    (setv (get repeatLikelyhoodIntegerArray Canvas.KEY_NUM1) (smallIntegerSingletonFactory.getAt 10))
    (setv inputProbability (InputProbability likelyhoodIntegerArray repeatLikelyhoodIntegerArray 42 NoTimeDelayHelper.SINGLETON))
    (return (inputProbability.toHashtable))))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.time.NoTimeDelayHelper import NoTimeDelayHelper
; from org.allbinary.util.ABHashtable import ABHashtable

