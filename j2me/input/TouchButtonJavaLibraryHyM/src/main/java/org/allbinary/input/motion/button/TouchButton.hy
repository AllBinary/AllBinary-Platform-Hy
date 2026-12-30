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
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.graphics.paint.Paintable [Paintable])
(defclass [java_inherited_overloads] TouchButton [Paintable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "touchButtonInput" None))
    (. (vars self) (setdefault "animationInterface" None))
    (. (vars self) (setdefault "hintAnimationInterface" None))
    (. (vars self) (setdefault "rawRectangle" None))
    (. (vars self) (setdefault "xBorder" 0))
    (. (vars self) (setdefault "yBorder" 0))
    (. (vars self) (setdefault "rectangleP" None))
    (. (vars self) (setdefault "cellPositionP" None))
    (. (vars self) (setdefault "animationX" 0))
    (. (vars self) (setdefault "animationY" 0))
    (. (vars self) (setdefault "hintAnimationY" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.RectangleFactory [RectangleFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "touchButtonInput" (vars self))
      (setv self.touchButtonInput None))
    (when (not-in "animationInterface" (vars self))
      (setv self.animationInterface None))
    (when (not-in "hintAnimationInterface" (vars self))
      (setv self.hintAnimationInterface None))
    (when (not-in "rawRectangle" (vars self))
      (setv self.rawRectangle None))
    (when (not-in "xBorder" (vars self))
      (setv self.xBorder 0))
    (when (not-in "yBorder" (vars self))
      (setv self.yBorder 0))
    (setv self.rectangleP RectangleFactory.SINGLETON)
    (when (not-in "cellPositionP" (vars self))
      (setv self.cellPositionP None))
    (when (not-in "animationX" (vars self))
      (setv self.animationX 0))
    (when (not-in "animationY" (vars self))
      (setv self.animationY 0))
    (when (not-in "hintAnimationY" (vars self))
      (setv self.hintAnimationY 0))
    None)
  (defn [staticmethod] createButton [#^ TouchButtonInput touchButtonInput #^ TouchButtonResource touchButtonResource #^ Rectangle rawRectangle #^ CellPosition cellPosition #^ int xBorder #^ int yBorder]
    (import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory [FeaturedAnimationInterfaceFactoryInterfaceFactory])
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (return (TouchButton touchButtonInput (. (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance) (get touchButtonResource.RESOURCE) (getInstance 0)) (. (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance) (get touchButtonResource.HINT) (getInstance 0)) rawRectangle cellPosition xBorder yBorder)))
  (defn __init__ [self #^ TouchButtonInput touchButtonInput #^ Animation animationInterface #^ Animation hintAnimationInterface #^ Rectangle rawRectangle #^ CellPosition cellPosition #^ int xBorder #^ int yBorder]
    (__class__._java_defaults self)
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.touchButtonInput touchButtonInput)
    (setv self.animationInterface animationInterface)
    (setv self.hintAnimationInterface hintAnimationInterface)
    (setv self.rawRectangle rawRectangle)
    (setv self.cellPositionP cellPosition)
    (setv self.xBorder xBorder)
    (setv self.yBorder yBorder)
    (self.updateRectangle)
    (self.logUtil.putF (str (. (StringMaker) (append "Created: ") (append (str self)))) self self.commonStrings.CONSTRUCTOR)
    None)
  (defn paintHint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.hintAnimationInterface.paintXY graphics self.animationX self.hintAnimationY)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.animationInterface.paintXY graphics self.animationX self.animationY)
    None)
  (defn updateRectangle [self]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (try
      (setv pointFactory (PointFactory.getInstance))
      (setv x (* (self.rawRectangle.getWidth) (self.cellPositionP.getColumn)))
      (setv y (* (self.rawRectangle.getHeight) (self.cellPositionP.getRow)))
      (setv self.rectangleP (Rectangle (pointFactory.createXY (if (and (<= (setx _jw (+ x self.xBorder)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ y self.yBorder)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) (self.rawRectangle.getWidth) (self.rawRectangle.getHeight)))
      (setv point (self.rectangleP.getPoint))
      (setv self.animationX (point.getX))
      (setv self.animationY (point.getY))
      (setv self.hintAnimationY (if (and (<= (setx _jw (- self.animationY 32)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "updateRectangle" e)))
    None)
  (defn getCellPosition [self]
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (return self.cellPositionP))
  (defn getRectangle [self]
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (return self.rectangleP))
  (defn getTouchButtonInput [self]
    (return self.touchButtonInput))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv stringBuffer (StringMaker))
    (setv stringUtil (StringUtil.getInstance))
    (stringBuffer.append "TouchButton: ")
    (stringBuffer.append (stringUtil.toString (self.getRectangle)))
    (stringBuffer.append " CellPosition: ")
    (stringBuffer.append (stringUtil.toString self.cellPositionP))
    (stringBuffer.append " xBorder: ")
    (stringBuffer.appendint self.xBorder)
    (stringBuffer.append " yBorder: ")
    (stringBuffer.appendint self.yBorder)
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory import FeaturedAnimationInterfaceFactoryInterfaceFactory
; from org.allbinary.graphics.CellPosition import CellPosition
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.RectangleFactory import RectangleFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings

