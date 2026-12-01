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
  (defn calculate [self hashMap]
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
    (self.setWidth (- self.maxX self.minX))
    (self.setHeight (- self.maxY self.minY))
    (setv max (self.getWidth))
    (when (> (self.getHeight) max)
      (setv max (self.getHeight)))
    (setv middle (int (/ max 2)))
    (setv commonLabels (CommonLabels.getInstance))
    (setv s (str (. (StringMaker) (append commonLabels.WIDTH_LABEL) (appendint (self.getWidth)) (append commonLabels.HEIGHT_LABEL) (appendint (self.getHeight)) (append " max: ") (appendint max) (append " middle: ") (appendint middle))))
    (self.logUtil.putF s self self.commonStrings.GET_INSTANCE)
    (setv currentMiddleX (+ self.minX (int (/ (self.getWidth) 2))))
    (setv currentMiddleY (+ self.minY (int (/ (self.getHeight) 2))))
    (setv self.dx (- middle currentMiddleX))
    (setv self.dy (- middle currentMiddleY))
    None)
  (defn transform [self hashMap]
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
  (defn getInstance [self pointVector]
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
  (defn [staticmethod] translate [list_ x y]
    (import org.allbinary.graphics.pipeline.BasicGraphicsPipeline [BasicGraphicsPipeline])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv graphicsPipe (BasicGraphicsPipeline list_))
    (graphicsPipe.createMatrix)
    (graphicsPipe.translate x y)
    (return (graphicsPipe.getMatrix)))
  (defn getWidth [self]
    (return self.width))
  (defn setWidth [self width]
    (setv self.width width)
    None)
  (defn getHeight [self]
    (return self.height))
  (defn setHeight [self height]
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

