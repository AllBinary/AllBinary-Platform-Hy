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
; package org.allbinary.game.ag.layer.hud.basic
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud [GameNotificationHud])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(defclass [java_inherited_overloads] PlayerGameNotificationHud [#* (java_bases GameNotificationHud UpdateMyFontInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "gameTickTimeDelayHelper" None))
    (. (vars self) (setdefault "EMPTY_STRING" None))
    (. (vars self) (setdefault "displayInfo_pPlayerGameNotificationHud" None))
    (. (vars self) (setdefault "timeDelayHelper" None))
    (. (vars self) (setdefault "circularIndexUtil" None))
    (. (vars self) (setdefault "gameNotification" None))
    (. (vars self) (setdefault "permanentGameNotification" None))
    (. (vars self) (setdefault "setAndRemoveProcessor" None))
    (. (vars self) (setdefault "nextUnremoveableProcessor" None))
    (. (vars self) (setdefault "processor" None))
    (. (vars self) (setdefault "PERMANENT_GAME_NOTIFICATION" None))
    (. (vars self) (setdefault "lastString" None))
    (. (vars self) (setdefault "string" None))
    (. (vars self) (setdefault "point" None))
    (. (vars self) (setdefault "width" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.canvas.Processor [Processor])
    (import org.allbinary.game.ag.layer.hud.basic.notification.GameNotification [GameNotification])
    (import org.allbinary.graphics.CustomGPoint [CustomGPoint])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.time.GameTickTimeDelayHelperFactory [GameTickTimeDelayHelperFactory])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv self.gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.getInstance))
    (setv self.EMPTY_STRING (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.displayInfo_pPlayerGameNotificationHud (DisplayInfoSingleton.getInstance))
    (setv self.timeDelayHelper (TimeDelayHelper 0))
    (when (not-in "circularIndexUtil" (vars self))
      (setv self.circularIndexUtil None))
    (setv self.gameNotification (GameNotification))
    (setv self.permanentGameNotification (GameNotification))
    (setv self.setAndRemoveProcessor (SetAndRemoveProcessor self))
    (setv self.nextUnremoveableProcessor (NextUnremoveableProcessor self))
    (setv self.processor (Processor.getInstance))
    (setv self.PERMANENT_GAME_NOTIFICATION "Permanent Game Notification: ")
    (setv self.lastString (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.string self.EMPTY_STRING)
    (setv self.point CustomGPoint.NULL_CUSTOM_POINT)
    (when (not-in "width" (vars self))
      (setv self.width 0))
    None)
  (defn __init__ [self #^ int location #^ int direction #^ int bufferZone #^ BasicColor basicColor]
    (__class__._java_defaults self)
    (import org.allbinary.game.layer.hud.event.GameNotificationEventHandler [GameNotificationEventHandler])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (. (super) (__init__ location direction bufferZone basicColor))
    (__class__._init_fields self)
    (setv self.circularIndexUtil (CircularIndexUtil.createInstance 0))
    (setv gameNotificationEventHandler (GameNotificationEventHandler.getInstance))
    (gameNotificationEventHandler.removeAllListeners)
    (gameNotificationEventHandler.addListenerInterface self)
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.canvas.Processor [Processor])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (java_super_call (super) "updateMeasurement" graphics)
      (setv font (graphics.getFont))
      (setv self.width (font.stringWidth self.string))
      (self.processor.process)
      (setv self.processor (Processor.getInstance))
      (except [e Exception]
        (setv logUtil (LogUtil.getInstance))
        (setv commonStrings (CommonStrings.getInstance))
        (logUtil.put commonStrings.EXCEPTION self commonStrings.UPDATE e)))
    None)
  (defn getPoint [self #^ int x #^ int y]
    (import org.allbinary.graphics.CustomGPoint [CustomGPoint])
    (import org.allbinary.graphics.GPoint [GPoint])
    (setv self.point (CustomGPoint.getInstance3 0 0))
    (self.point.setX x)
    (self.point.setY y)
    (return self.point))
  (defn add [self #^ str string #^ int seconds #^ BasicColor basicColor #^ bool permanent]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (if permanent
      (do
        (when (!= self.lastString string)
          (setv self.lastString string)
          (self.logUtil.putF (str (. (StringMaker) (append self.PERMANENT_GAME_NOTIFICATION) (append string))) self self.commonStrings.ADD))
        (self.permanentGameNotification.add string seconds basicColor)
        (self.circularIndexUtil.setSize (self.permanentGameNotification.getSize)))
      (self.gameNotification.add string seconds basicColor))
    None)
  (defn processTick [self]
    (import org.allbinary.business.advertisement.GameAdStateFactory [GameAdStateFactory])
    (import org.allbinary.game.GameAdState [GameAdState])
    (when (self.timeDelayHelper.isTime self.gameTickTimeDelayHelper.startTime)
      (setv gameAdState (. (GameAdStateFactory.getInstance) (getCurrentInstance)))
      (if (gameAdState.isShowingAtLocation (self.getLocation))
        (setv self.offsetY (- 54))
        (setv self.offsetY 0))
      (cond
        (> (self.gameNotification.getSize) 0)
          (self.setAndRemove)
        (> (self.permanentGameNotification.getSize) 0)
          (self.setNextUnremoveable)
        True
          (setv self.string self.EMPTY_STRING)))
    None)
  (defn setAndRemove [self]
    (setv self.string (self.gameNotification.stringList.removeAt 0))
    (setv self.processor self.setAndRemoveProcessor)
    (setv self.myFontProcessor self.updateMyFontProcessor)
    None)
  (defn setAndRemoveProcess [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (self.setX (>> (- (self.displayInfo_pPlayerGameNotificationHud.getLastWidth) self.width) 1))
    (self.point.setX (self.getX))
    (self.point.setY (self.getY))
    (setv time (self.gameNotification.timeList.removeAt 0))
    (setv iTime (if (and (<= (setx _jw (* (int time) 1000)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (when (= iTime 0)
      (setv iTime 500))
    (setv self.timeDelayHelper.delay iTime)
    (self.setBasicColorP (self.gameNotification.colorList.removeAt 0))
    None)
  (defn setNextUnremoveable [self]
    (setv index (self.circularIndexUtil.getIndex))
    (setv self.string (get self.permanentGameNotification.stringList.objectArray index))
    (setv self.processor self.nextUnremoveableProcessor)
    (setv self.myFontProcessor self.updateMyFontProcessor)
    None)
  (defn setNextUnremoveableProcess [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv index (self.circularIndexUtil.getIndex))
    (self.setX (>> (- (self.displayInfo_pPlayerGameNotificationHud.getLastWidth) self.width) 1))
    (self.point.setX (self.getX))
    (self.point.setY (self.getY))
    (setv time (get self.permanentGameNotification.timeList.objectArray index))
    (setattr self.timeDelayHelper "delay" (if (and (<= (setx _jw (* (int time) 1000)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (self.setBasicColorP (get self.permanentGameNotification.colorList.objectArray index))
    (self.circularIndexUtil.next)
    None)
  (defn clear [self]
    (self.gameNotification.clear)
    (self.permanentGameNotification.clear)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (java_super_call (super) "paintString" graphics self.string)
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.business.advertisement.GameAdStateFactory import GameAdStateFactory
; from org.allbinary.canvas.Processor import Processor
; from org.allbinary.game.GameAdState import GameAdState
; from org.allbinary.game.ag.layer.hud.basic.notification.GameNotification import GameNotification
; from org.allbinary.game.layer.hud.event.GameNotificationEventHandler import GameNotificationEventHandler
; from org.allbinary.graphics.CustomGPoint import CustomGPoint
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
; from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil
(import org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor [SetAndRemoveProcessor])
(import org.allbinary.game.ag.layer.hud.basic.NextUnremoveableProcessor [NextUnremoveableProcessor])

