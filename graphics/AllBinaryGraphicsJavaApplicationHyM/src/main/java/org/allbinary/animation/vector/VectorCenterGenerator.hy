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
; package org.allbinary.animation.vector
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass VectorCenterGenerator []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.minX 2147483647)
    (setv self.minY 2147483647)
    (setv self.maxX (- 2147483648))
    (setv self.maxY (- 2147483648))
    (setv self.dx 0)
    (setv self.dy 0)
    (when (not-in "width" (vars self))
      (setv self.width 0))
    (when (not-in "height" (vars self))
      (setv self.height 0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn calculate [self #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface [GraphicItemInterface])
    (import org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem [LinesGraphicItem])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (setv graphicItemArray (. (hashMap.keySet) (toArray)))
    (setv size (len graphicItemArray))
    (for [index (range 0 size)]
      (setv item (hashMap.get (get graphicItemArray index)))
      (when (= (item.getName) (LinesGraphicItem.getStaticName))
        (self.getInstance (. (item.getPointsInterface) (getPoints)))))
    (self.logUtil.putF (+ "minX: " (str self.minX) " minY: " (str self.minY) " maxX: " (str self.maxX) " maxY: " (str self.maxY)) self self.commonStrings.GET_INSTANCE)
    (self.setWidth (if (and (<= (setx _jw (- self.maxX self.minX)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (self.setHeight (if (and (<= (setx _jw (- self.maxY self.minY)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv max (self.getWidth))
    (when (> (self.getHeight) max)
      (setv max (self.getHeight)))
    (setv middle (java_idiv max 2))
    (setv commonLabels (CommonLabels.getInstance))
    (setv s (str (. (StringMaker) (append commonLabels.WIDTH_LABEL) (appendint (self.getWidth)) (append commonLabels.HEIGHT_LABEL) (appendint (self.getHeight)) (append " max: ") (appendint max) (append " middle: ") (appendint middle))))
    (self.logUtil.putF s self self.commonStrings.GET_INSTANCE)
    (setv currentMiddleX (if (and (<= (setx _jw (+ self.minX (java_idiv (self.getWidth) 2))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv currentMiddleY (if (and (<= (setx _jw (+ self.minY (java_idiv (self.getHeight) 2))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.dx (if (and (<= (setx _jw (- middle currentMiddleX)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.dy (if (and (<= (setx _jw (- middle currentMiddleY)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    None)
  (defn transform [self #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface [GraphicItemInterface])
    (import org.allbinary.graphics.j2me.workarea.tools.Points [Points])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (self.calculate hashMap)
    (self.logUtil.putF (str (. (StringMaker) (append " dx: ") (appendint self.dx) (append " dy: ") (appendint self.dy))) self self.commonStrings.GET_INSTANCE)
    (setv graphicItemArray (. (hashMap.keySet) (toArray)))
    (setv size (len graphicItemArray))
    (for [index (range 0 size)]
      (setv item (hashMap.get (get graphicItemArray index)))
      (setv list_ (VectorCenterGenerator.translate (. (item.getPointsInterface) (getPoints)) self.dx self.dy))
      (setv newPoints (Points))
      (newPoints.addPoints list_)
      (item.setPointsInterface newPoints))
    None)
  (defn getInstance [self #^ BasicArrayList pointVector]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (setv size (pointVector.size))
      (for [index (range 0 size)]
        (setv point (pointVector.get index))
        (when (< (point.getX) self.minX)
          (setv self.minX (point.getX)))
        (when (> (point.getX) self.maxX)
          (setv self.maxX (point.getX)))
        (when (< (point.getY) self.minY)
          (setv self.minY (point.getY)))
        (when (> (point.getY) self.maxY)
          (setv self.maxY (point.getY))))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.GET_INSTANCE e)
        (raise e)))
    None)
  (defn [staticmethod] translate [#^ BasicArrayList list_ #^ int x #^ int y]
    (import org.allbinary.graphics.pipeline.BasicGraphicsPipeline [BasicGraphicsPipeline])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv graphicsPipe (BasicGraphicsPipeline list_))
    (graphicsPipe.createMatrix)
    (graphicsPipe.translate x y)
    (return (graphicsPipe.getMatrix)))
  (defn getWidth [self]
    (return self.width))
  (defn setWidth [self #^ int width]
    (setv self.width width)
    None)
  (defn getHeight [self]
    (return self.height))
  (defn setHeight [self #^ int height]
    (setv self.height height)
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface import GraphicItemInterface
; from org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem import LinesGraphicItem
; from org.allbinary.graphics.j2me.workarea.tools.Points import Points
; from org.allbinary.graphics.pipeline.BasicGraphicsPipeline import BasicGraphicsPipeline
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList

