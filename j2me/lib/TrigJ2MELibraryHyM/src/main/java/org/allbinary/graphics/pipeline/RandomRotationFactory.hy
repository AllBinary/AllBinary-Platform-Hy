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
; package org.allbinary.graphics.pipeline
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass RandomRotationFactory []
  (setv #^ RandomRotationFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.rand.MyRandomFactory [MyRandomFactory])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (setv self.myRandomFactory (MyRandomFactory.getInstance))
    (setv self.angleFactory (AngleFactory.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return RandomRotationFactory.instance))
  (defn getInstanceList [self #^ BasicArrayList vector #^ int howMuch]
    (import org.allbinary.graphics.pipeline.BasicGraphicsPipeline [BasicGraphicsPipeline])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv graphicsPipe (BasicGraphicsPipeline vector))
    (graphicsPipe.createMatrix)
    (graphicsPipe.rotateToAngle (self.angleFactory.getAt (self.getNextRandomAngle howMuch)))
    (return (graphicsPipe.getMatrix)))
  (defn getNextRandomAngle [self #^ int howMuch]
    (return (self.myRandomFactory.getNextInt (if (and (<= (setx _jw (* howMuch 10)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))))

; from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
; from org.allbinary.math.AngleFactory import AngleFactory
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _RandomRotationFactory_instance []
  (return (RandomRotationFactory)))

(lazy_static RandomRotationFactory "instance" _RandomRotationFactory_instance)

