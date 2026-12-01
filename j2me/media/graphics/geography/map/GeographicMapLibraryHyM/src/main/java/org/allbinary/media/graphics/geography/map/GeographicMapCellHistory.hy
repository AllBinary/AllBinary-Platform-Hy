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
; package org.allbinary.media.graphics.geography.map
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(defclass GeographicMapCellHistory [UpdateMyFontInterface]
  (setv #^ (get list GeographicMapCellHistory) NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY (* [None] 0))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.animation.text.TextAnimation [TextAnimation])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.booleanFactory (BooleanFactory.getInstance))
    (when (not-in "list_" (vars self))
      (setv self.list_ None))
    (when (not-in "visitedList" (vars self))
      (setv self.visitedList None))
    (setv self.MISSED_INFO "Missed")
    (setv self.animation (TextAnimation self.MISSED_INFO (AnimationBehavior.getInstance)))
    (setv self.myFontProcessor (UpdateMyFontProcessor self))
    (when (not-in "totalVisited" (vars self))
      (setv self.totalVisited 0))
    (setv self.halfWidth 0)
    (setv self.fontHeight 0)
    (setv self.RED (int (. (BasicColorFactory.getInstance) RED)))
    None)
  (defn __init__ [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
    (setv self.list_ (BasicArrayListD))
    (setv self.visitedList (BasicArrayListD))
    (self.init)
    None)
  (defn updateMeasurement [self graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (setv font (graphics.getFont))
    (setv self.fontHeight (font.getHeight))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn getTotalVisited [self]
    (return self.totalVisited))
  (defn getTotalNotVisited [self]
    (return (- (self.getSize) self.totalVisited)))
  (defn getSize [self]
    (return (self.list_.size)))
  (defn trackAll [self list_]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv size (list_.size))
    (self.list_.ensureCapacity size)
    (self.visitedList.ensureCapacity size)
    (setv geographicMapCellPosition None)
    (for [index (range 0 size)]
      (setv geographicMapCellPosition (list_.get index))
      (self.track geographicMapCellPosition))
    None)
  (defn track [self geographicMapCellPosition]
    (when (not (self.list_.contains geographicMapCellPosition))
      (self.list_.add geographicMapCellPosition)
      (self.visitedList.add self.booleanFactory.FALSE))
    None)
  (defn getTracked [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.list_))
  (defn getVisited [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.visitedList))
  (defn getAfterIfNotLast [self geographicMapCellPosition]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv localList self.list_)
    (setv index (localList.indexOf geographicMapCellPosition))
    (when (> (localList.size) (+ index 1))
      (return (localList.get (+ index 1))))
    (return geographicMapCellPosition))
  (defn getFirstUnvisited [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv localList self.list_)
    (setv localVisitedList self.visitedList)
    (setv size (localVisitedList.size))
    (setv value None)
    (for [index (range 0 size)]
      (setv value (self.visitedList.get index))
      (when (= value self.booleanFactory.FALSE)
        (return (localList.get index))))
    (return (localList.get 0)))
  (defn getFirstUnvisitedIndex [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv localVisitedList self.visitedList)
    (setv size (localVisitedList.size))
    (setv value None)
    (for [index (range 0 size)]
      (setv value (self.visitedList.get index))
      (when (= value self.booleanFactory.FALSE)
        (return index)))
    (return 0))
  (defn getInPathButNotTracked [self pathList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv inPathButNotTrackedList (BasicArrayListD))
    (setv localList self.list_)
    (setv size (pathList.size))
    (setv geographicMapCellPosition None)
    (for [index (range 0 size)]
      (setv geographicMapCellPosition (pathList.get index))
      (when (not (localList.contains geographicMapCellPosition))
        (inPathButNotTrackedList.add geographicMapCellPosition)))
    (return inPathButNotTrackedList))
  (defn isVisited [self geographicMapCellPosition]
    (setv index (self.list_.indexOf geographicMapCellPosition))
    (if (!= index (- 1))
      (do
        (setv value (self.visitedList.get index))
        (when (= value self.booleanFactory.TRUE)
          (return True)))
      None)
    (return False))
  (defn visit [self geographicMapCellPosition]
    (setv index (self.list_.indexOf geographicMapCellPosition))
    (setv value None)
    (if (!= index (- 1))
      (do
        (setv value (self.visitedList.get index))
        (setv TRUE self.booleanFactory.TRUE)
        (when (!= value TRUE)
          (self.visitedList.set index TRUE)
          (+= self.totalVisited 1)
          (return True)))
      None)
    (return False))
  (defn isAllVisited [self]
    (if (= self.totalVisited (- (self.getSize) 1))
      (return True)
      (return False))
    None)
  (defn isAllVisited2 [self]
    (if (= self.totalVisited (self.getSize))
      (return True)
      (return False))
    None)
  (defn isPortionVisited [self basicDecimal]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (setv size (self.getSize))
    (setv numberRequired (int (/ (- (% (+ (<< size (& (basicDecimal.getScaledFactor) 31)) 0x80000000) 0x100000000) 0x80000000) (int (basicDecimal.getUnscaled)))))
    (setv numberNotVisited (- (self.getSize) 1 self.totalVisited))
    (if (> (- size numberNotVisited) numberRequired)
      (return True)
      (return False))
    None)
  (defn reset [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv localVisitedList self.visitedList)
    (setv localFalseBoolean self.booleanFactory.FALSE)
    (setv size (localVisitedList.size))
    (for [index (range (- size 1) (- 0 1) (- 1))]
      (localVisitedList.set index localFalseBoolean))
    (setv self.totalVisited 0)
    None)
  (defn paintNotVisitedRelativeToPoint [self graphics tiledLayer point]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.graphics.GPoint [GPoint])
    (setv x (- (point.getX) (tiledLayer.getXP)))
    (setv y (- (point.getY) (tiledLayer.getYP)))
    (when (= self.halfWidth 0)
      (setv self.halfWidth (>> (. (graphics.getFont) (stringWidth self.MISSED_INFO)) 1)))
    (setv height (* 2 self.fontHeight))
    (self.animation.paintXY graphics (+ x self.halfWidth) (+ y height))
    None)
  (defn paintNotVisited [self graphics geographicMapInterface]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (self.myFontProcessor.process graphics)
      (graphics.setColor self.RED)
      (setv localVisitedList self.visitedList)
      (setv size (localVisitedList.size))
      (setv geographicMapCellPosition None)
      (setv isCellVisitedBoolean None)
      (setv index size)
      (while (>= (setx index (- index 1)) 0)
        (setv geographicMapCellPosition (self.list_.get index))
        (setv isCellVisitedBoolean (localVisitedList.get index))
        (when (not isCellVisitedBoolean)
          (self.paintNotVisitedRelativeToPoint graphics (geographicMapInterface.getAllBinaryTiledLayer) (geographicMapCellPosition.getPoint))))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self "paintNotVisited" e)))
    None)
  (defn init [self]
    (self.list_.clear)
    (self.visitedList.clear)
    (setv self.totalVisited 0)
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.animation.text.TextAnimation import TextAnimation
; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor
; from org.allbinary.logic.math.BasicDecimal import BasicDecimal

