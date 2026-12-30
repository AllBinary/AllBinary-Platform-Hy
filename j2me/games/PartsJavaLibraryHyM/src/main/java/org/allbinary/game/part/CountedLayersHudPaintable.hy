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
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.graphics.paint.PaintableInterface [PaintableInterface])
(defclass CountedLayersHudPaintable [#* (java_bases PaintableInterface UpdateMyFontInterface)]
  (setv #^ int XXStringWidth 0)
  (defn _init_fields [self]
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (setv self.displayInfoSingleton (DisplayInfoSingleton.getInstance))
    (when (not-in "partInterfaceArray" (vars self))
      (setv self.partInterfaceArray None))
    (when (not-in "countedTotalStringColor" (vars self))
      (setv self.countedTotalStringColor 0))
    (when (not-in "countedPartsBorder" (vars self))
      (setv self.countedPartsBorder 0))
    (when (not-in "startIndex" (vars self))
      (setv self.startIndex 0))
    (when (not-in "dropSize" (vars self))
      (setv self.dropSize 0))
    (setv self.myFontProcessor (UpdateMyFontProcessor self))
    (when (not-in "height" (vars self))
      (setv self.height 0))
    None)
  (defn __init__ [self #^ (get list PartInterface) partInterfaceArray #^ int dropSize #^ int startIndex #^ int countedTotalStringColor #^ int countedPartsBorder]
    (__class__._init_fields self)
    (setv self.partInterfaceArray partInterfaceArray)
    (setv self.startIndex startIndex)
    (setv self.countedTotalStringColor countedTotalStringColor)
    (setv self.countedPartsBorder countedPartsBorder)
    (setv self.dropSize dropSize)
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (setv font (graphics.getFont))
    (setv self.height (font.getHeight))
    (when (> self.dropSize (font.getHeight))
      (setv self.height self.dropSize))
    (when (= CountedLayersHudPaintable.XXStringWidth 0)
      (setv XXString "XX")
      (setv CountedLayersHudPaintable.XXStringWidth (font.stringWidth XXString)))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface [PickedUpLayerInterfaceFactoryInterface])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (self.myFontProcessor.process graphics)
    (setv lastWidth (self.displayInfoSingleton.getLastWidth))
    (setv widthEdge (if (and (<= (setx _jw (- lastWidth self.dropSize)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv size (len self.partInterfaceArray))
    (setv count 0)
    (setv y 0)
    (setv countedLayerInterfaceFactory None)
    (setv pickedUpLayerInterfaceFactoryInterface None)
    (setv layerInterface None)
    (setv charArray None)
    (for [index (range self.startIndex size)]
      (setv countedLayerInterfaceFactory (get self.partInterfaceArray index))
      (when (> (countedLayerInterfaceFactory.getTotal) 0)
        (setv pickedUpLayerInterfaceFactoryInterface (countedLayerInterfaceFactory.getCountedPickedUpLayerInterfaceFactory))
        (setv layerInterface (pickedUpLayerInterfaceFactoryInterface.getIconLayer))
        (setv y (if (and (<= (setx _jw (+ 40 (* count self.height))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (layerInterface.setPosition widthEdge y (layerInterface.getZP))
        (layerInterface.paint graphics)
        (graphics.setColor self.countedTotalStringColor)
        (countedLayerInterfaceFactory.paint graphics)
        (setv charArray (countedLayerInterfaceFactory.getTotalString))
        (graphics.drawChars charArray 0 (len charArray) (- widthEdge (countedLayerInterfaceFactory.getXOffset)) y 0)
        (setv count (if (!= count 2147483647) (+ count 1) (- 2147483648)))))
    (when (> count 0)
      (graphics.setColor self.countedPartsBorder)
      (graphics.drawRect (if (and (<= (setx _jw (- lastWidth (+ CountedLayersHudPaintable.XXStringWidth self.dropSize))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 40 (if (and (<= (setx _jw (+ CountedLayersHudPaintable.XXStringWidth self.dropSize)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ (* count self.height) 3)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    None)
  (defn paintThreed [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface import PickedUpLayerInterfaceFactoryInterface
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer

