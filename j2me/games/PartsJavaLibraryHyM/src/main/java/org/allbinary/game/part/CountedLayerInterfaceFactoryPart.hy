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
; package org.allbinary.game.part
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.game.part.PartInterface [PartInterface])
(defclass CountedLayerInterfaceFactoryPart [#* (java_bases PartInterface UpdateMyFontInterface)]
  (setv #^ CountedLayerInterfaceFactoryPart NULL_COUNTED_LAYER_INTERFACE_FACTORY None)
  (defn _init_fields [self]
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory [CountedPickedUpLayerInterfaceFactory])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (setv self.updateMyFontProcessor (UpdateMyFontProcessor self))
    (setv self.myFontProcessor self.updateMyFontProcessor)
    (setv self.animationInterface (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)))
    (when (not-in "total" (vars self))
      (setv self.total 0))
    (setv self.totalString (. (NullUtil.getInstance) NULL_CHAR_ARRAY))
    (when (not-in "xOffset" (vars self))
      (setv self.xOffset 0))
    (setv self.countedPickedUpLayerInterfaceFactory CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY)
    (when (not-in "primitiveLongUtil" (vars self))
      (setv self.primitiveLongUtil None))
    None)
  (defn __init__ [self #^ int total #^ CountedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory]
    (import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory [CountedPickedUpLayerInterfaceFactory])
    (import org.allbinary.logic.math.PrimitiveLongUtil [PrimitiveLongUtil])
    (__class__._init_fields self)
    (setv self.primitiveLongUtil (PrimitiveLongUtil.createPowerOfTen 1000))
    (self.init total countedPickedUpLayerInterfaceFactory)
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (setv font (graphics.getFont))
    (self.setXOffset (+ (font.charsWidth self.totalString 0 (self.primitiveLongUtil.getCurrentTotalDigits)) (>> (font.getSize) 1)))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn init [self #^ int total #^ CountedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory]
    (import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory [CountedPickedUpLayerInterfaceFactory])
    (self.setCountedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory)
    (setv self.total total)
    None)
  (defn getInstance [self #^ (get ABHashtable #(object object)) hashtable #^ int x #^ int y #^ int z]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (if (> self.total 0)
      (do
        (self.setTotal (if (and (<= (setx _jw (- self.total 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (return (. (self.getCountedPickedUpLayerInterfaceFactory) (getNextInstance hashtable x y z))))
      (raise (Exception "No more left. Could use a listener to automatically remove")))
    None)
  (defn getTotal [self]
    (return self.total))
  (defn setTotal [self #^ int total]
    (setv self.total total)
    (setv self.totalString (self.primitiveLongUtil.getCharArray total))
    (setv self.myFontProcessor self.updateMyFontProcessor)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    None)
  (defn paintThreed [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn getAnimationInterface [self]
    (import org.allbinary.animation.Animation [Animation])
    (return self.animationInterface))
  (defn setAnimationInterface [self #^ Animation animationInterface]
    (import org.allbinary.animation.Animation [Animation])
    (setv self.animationInterface animationInterface)
    None)
  (defn getXOffset [self]
    (return self.xOffset))
  (defn setXOffset [self #^ int totalStringWidth]
    (setv self.xOffset totalStringWidth)
    None)
  (defn getTotalString [self]
    (return self.totalString))
  (defn getCountedPickedUpLayerInterfaceFactory [self]
    (import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory [CountedPickedUpLayerInterfaceFactory])
    (return self.countedPickedUpLayerInterfaceFactory))
  (defn setCountedPickedUpLayerInterfaceFactory [self #^ CountedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory]
    (import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory [CountedPickedUpLayerInterfaceFactory])
    (setv self.countedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory)
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
; from org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory import CountedPickedUpLayerInterfaceFactory
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.math.PrimitiveLongUtil import PrimitiveLongUtil
; from org.allbinary.util.ABHashtable import ABHashtable
(defn _CountedLayerInterfaceFactoryPart_NULL_COUNTED_LAYER_INTERFACE_FACTORY []
  (import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory [CountedPickedUpLayerInterfaceFactory])
  (return (CountedLayerInterfaceFactoryPart 0 CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY)))

(lazy_static CountedLayerInterfaceFactoryPart "NULL_COUNTED_LAYER_INTERFACE_FACTORY" _CountedLayerInterfaceFactoryPart_NULL_COUNTED_LAYER_INTERFACE_FACTORY)

