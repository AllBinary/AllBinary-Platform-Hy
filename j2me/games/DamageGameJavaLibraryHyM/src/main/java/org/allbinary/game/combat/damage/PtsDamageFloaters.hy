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
; package org.allbinary.game.combat.damage
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.combat.damage.DamageFloaters [DamageFloaters])
(defclass [java_inherited_overloads] PtsDamageFloaters [DamageFloaters]
  (setv #^ BasicColorArrayIndexer basicColorArrayIndexer None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "basicSetColorUtil" None))
    (. (vars self) (setdefault "layerInterface" None))
    (. (vars self) (setdefault "lastDamage" None))
    (. (vars self) (setdefault "lastDamageString" None))
    (. (vars self) (setdefault "lastDamageStringSizeArray" None))
    (. (vars self) (setdefault "circularIndexUtil" None))
    (. (vars self) (setdefault "primitiveLongUtil" None))
    (. (vars self) (setdefault "myRandomFactory" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.rand.MyRandomFactory [MyRandomFactory])
    (import org.allbinary.graphics.color.BasicColorSetUtil [BasicColorSetUtil])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (setv self.basicSetColorUtil (BasicColorSetUtil.getInstance))
    (when (not-in "layerInterface" (vars self))
      (setv self.layerInterface None))
    (setv self.lastDamage (* [0] 5))
    (setv self.lastDamageString (lfor _ (range 5) (* ["\x00"] 0)))
    (setv self.lastDamageStringSizeArray (* [0] 5))
    (setv self.circularIndexUtil (CircularIndexUtil.createInstance 5))
    (when (not-in "primitiveLongUtil" (vars self))
      (setv self.primitiveLongUtil None))
    (setv self.myRandomFactory (MyRandomFactory.getInstance))
    None)
  (defn __init__ [self #^ AllBinaryLayer layerInterface]
    (__class__._java_defaults self)
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.logic.java.character.CharArrayFactory [CharArrayFactory])
    (import org.allbinary.logic.math.PrimitiveLongUtil [PrimitiveLongUtil])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.primitiveLongUtil (PrimitiveLongUtil.createPowerOfTen 100000))
    (setv self.layerInterface layerInterface)
    (setv CHAR_ARRAY (. (CharArrayFactory.getInstance) (getZeroCharArray)))
    (for [index (range (if (and (<= (setx _jw (- (len self.lastDamageString) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv (get self.lastDamageString index) CHAR_ARRAY))
    None)
  (defn add [self #^ int damage]
    (setv index (self.circularIndexUtil.getIndex))
    (setv (get self.lastDamage index) damage)
    (self.lastDamageString.__setitem__ index (self.primitiveLongUtil.getCharArray (get self.lastDamage index)))
    (self.lastDamageStringSizeArray.__setitem__ index (self.primitiveLongUtil.getCurrentTotalDigits))
    (self.circularIndexUtil.next)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (setv viewPosition (self.layerInterface.getViewPosition))
    (setv x (viewPosition.getX))
    (setv y (viewPosition.getY))
    (for [index (range (if (and (<= (setx _jw (- (len self.lastDamage) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (when (!= (get self.lastDamage index) 0)
        (setv delta (if (and (<= (setx _jw (* 10 (+ index 2))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (self.basicSetColorUtil.setBasicColorP graphics (PtsDamageFloaters.basicColorArrayIndexer.get))
        (graphics.drawChars (get self.lastDamageString index) 0 (get self.lastDamageStringSizeArray index) (- x (self.myRandomFactory.getNextInt delta)) (if (and (<= (setx _jw (- y delta)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 0)
        (PtsDamageFloaters.basicColorArrayIndexer.next))
      (setv (get self.lastDamage index) 0))
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorArrayIndexer import BasicColorArrayIndexer
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.color.BasicColorSetUtil import BasicColorSetUtil
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.logic.java.character.CharArrayFactory import CharArrayFactory
; from org.allbinary.logic.math.PrimitiveLongUtil import PrimitiveLongUtil
; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil
; from org.allbinary.view.ViewPosition import ViewPosition
; from org.allbinary.view.ViewPositionBase import ViewPositionBase
(defn _PtsDamageFloaters_basicColorArrayIndexer []
  (import org.allbinary.graphics.color.BasicColor [BasicColor])
  (import org.allbinary.graphics.color.BasicColorArrayIndexer [BasicColorArrayIndexer])
  (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
  (return (BasicColorArrayIndexer [(. (BasicColorFactory.getInstance) WHITE) (. (BasicColorFactory.getInstance) RED) (. (BasicColorFactory.getInstance) YELLOW) (. (BasicColorFactory.getInstance) BLUE)])))

(lazy_static PtsDamageFloaters "basicColorArrayIndexer" _PtsDamageFloaters_basicColorArrayIndexer)

