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
; package org.allbinary.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(defclass BaseGameStatistics []
  (defn _init_fields [self]
    (import org.allbinary.logic.math.PrimitiveLongSingleton [PrimitiveLongSingleton])
    (import org.allbinary.logic.math.ScaleFactorFactory [ScaleFactorFactory])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.time.GameTickTimeDelayHelperFactory [GameTickTimeDelayHelperFactory])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv self.timeDelayHelper (TimeDelayHelper 2147483647))
    (setv self.updateDelayHelper (TimeDelayHelper 2000))
    (when (not-in "totalRefreshes" (vars self))
      (setv self.totalRefreshes 0))
    (when (not-in "totalFrames" (vars self))
      (setv self.totalFrames 0))
    (setv self.gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.getInstance))
    (setv self.DEFAULT_SCALE_FACTOR (. (ScaleFactorFactory.getInstance) DEFAULT_SCALE_FACTOR))
    (setv self.NOT "Not enough Time to Calculate")
    (setv self.EMPTY_STRING (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.STRING_ARRAY [" Total Time: " self.EMPTY_STRING " Total Frames: " self.EMPTY_STRING " Frames/10 Sec: " self.EMPTY_STRING " Total Paints: " self.EMPTY_STRING " Paints/10 Sec: " self.EMPTY_STRING])
    (setv self.SPACE_CHAR " ")
    (setv self.PLUS_CHAR "+")
    (setv self.X_CHAR "X")
    (setv self.CHAR_ARRAY [["F" "r" "a" "m" "e" "s" "/" "1" "0" " " "S" "e" "c" ":"] ["X" "X"] ["P" "a" "i" "n" "t" "s" "/" "1" "0" " " "S" "e" "c" ":"] ["X" "X"]])
    (setv self.primitiveLongSingleton (PrimitiveLongSingleton.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn init [self]
    (self.timeDelayHelper.setStartTimeTNT)
    (setv self.totalRefreshes 0)
    (setv self.totalFrames 0)
    None)
  (defn add [self string]
    None)
  (defn process [self]
    None)
  (defn nextFrame [self]
    (+= self.totalFrames 1)
    None)
  (defn nextRefresh [self]
    (+= self.totalRefreshes 1)
    None)
  (defn getRefreshRate [self]
    (setv elapsed (self.timeDelayHelper.getElapsed self.gameTickTimeDelayHelper.startTime))
    (if (> elapsed 1)
      (do
        (setv time (- (% (+ (int (int (/ self.totalRefreshes (>> (int elapsed) (& (int self.DEFAULT_SCALE_FACTOR) 63))))) 32768) 65536) 32768))
        (return time))
      (return 0))
    None)
  (defn getTimeDelayHelper [self]
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (return self.timeDelayHelper))
  (defn to2DCharArray [self]
    (setv totalTime (self.timeDelayHelper.getElapsed self.gameTickTimeDelayHelper.startTime))
    (setv totalTime (>> (int totalTime) (& (int self.DEFAULT_SCALE_FACTOR) 63)))
    (when (and (> totalTime 0) (self.updateDelayHelper.isTime self.gameTickTimeDelayHelper.startTime))
      (setv framesPerSec (int (/ self.totalFrames totalTime)))
      (cond
        (< framesPerSec 10)
          (do
            (setv (get (get self.CHAR_ARRAY 1) 0) self.SPACE_CHAR)
            (setv (get (get self.CHAR_ARRAY 1) 1) (get self.primitiveLongSingleton.NUMBER_CHAR_ARRAY framesPerSec)))
        (< framesPerSec 100)
          (do
            (setv tens (int (/ framesPerSec 10)))
            (setv removeTens (* tens 10))
            (setv (get (get self.CHAR_ARRAY 1) 0) (get self.primitiveLongSingleton.NUMBER_CHAR_ARRAY tens))
            (setv (get (get self.CHAR_ARRAY 1) 1) (get self.primitiveLongSingleton.NUMBER_CHAR_ARRAY (- framesPerSec removeTens))))
        True
          (do
            (setv (get (get self.CHAR_ARRAY 1) 0) self.PLUS_CHAR)
            (setv (get (get self.CHAR_ARRAY 1) 1) self.PLUS_CHAR)))
      (setv refreshesPerSec (int (/ self.totalRefreshes totalTime)))
      (cond
        (< refreshesPerSec 10)
          (do
            (setv (get (get self.CHAR_ARRAY 3) 0) self.X_CHAR)
            (setv (get (get self.CHAR_ARRAY 3) 1) (get self.primitiveLongSingleton.NUMBER_CHAR_ARRAY refreshesPerSec)))
        (< refreshesPerSec 100)
          (do
            (setv tens (int (/ refreshesPerSec 10)))
            (setv removeTens (* tens 10))
            (setv (get (get self.CHAR_ARRAY 3) 0) (get self.primitiveLongSingleton.NUMBER_CHAR_ARRAY (int (/ refreshesPerSec 10))))
            (setv (get (get self.CHAR_ARRAY 3) 1) (get self.primitiveLongSingleton.NUMBER_CHAR_ARRAY (- refreshesPerSec removeTens))))
        True
          (do
            (setv (get (get self.CHAR_ARRAY 3) 0) self.PLUS_CHAR)
            (setv (get (get self.CHAR_ARRAY 3) 1) self.PLUS_CHAR))))
    (return self.CHAR_ARRAY))
  (defn toStringArray [self]
    (setv totalTime (self.timeDelayHelper.getElapsed self.gameTickTimeDelayHelper.startTime))
    (setv totalTime (int (/ totalTime 10000)))
    (if (> totalTime 0)
      (do
        (setv (get self.STRING_ARRAY 1) (str totalTime))
        (setv (get self.STRING_ARRAY 3) (str self.totalFrames))
        (setv (get self.STRING_ARRAY 5) (str (int (/ self.totalFrames totalTime))))
        (setv (get self.STRING_ARRAY 7) (str self.totalRefreshes))
        (setv (get self.STRING_ARRAY 9) (str (int (/ self.totalRefreshes totalTime)))))
      (do
        (setv string self.EMPTY_STRING)
        (setv (get self.STRING_ARRAY 1) string)
        (setv (get self.STRING_ARRAY 3) string)
        (setv (get self.STRING_ARRAY 5) string)
        (setv (get self.STRING_ARRAY 7) string)
        (setv (get self.STRING_ARRAY 9) string)))
    (return self.STRING_ARRAY))
  (defn toStringAt [self totalTime]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (get self.STRING_ARRAY 0))
    (stringBuffer.appendlong totalTime)
    (stringBuffer.append (get self.STRING_ARRAY 2))
    (stringBuffer.appendlong self.totalFrames)
    (stringBuffer.append (get self.STRING_ARRAY 4))
    (stringBuffer.appendlong (int (/ self.totalFrames totalTime)))
    (when (> self.totalRefreshes 0)
      (stringBuffer.append (get self.STRING_ARRAY 6))
      (stringBuffer.appendlong self.totalRefreshes)
      (stringBuffer.append (get self.STRING_ARRAY 8))
      (stringBuffer.appendlong (int (/ self.totalRefreshes totalTime)))
      (stringBuffer.append (. (CommonSeps.getInstance) NEW_LINE)))
    (return (str stringBuffer)))
  (defn toString [self]
    (setv totalTime (self.timeDelayHelper.getElapsed self.gameTickTimeDelayHelper.startTime))
    (setv totalTime (int (/ totalTime 1000)))
    (if (> totalTime 0)
      (return (self.toStringAt totalTime))
      (return self.NOT))
    None)
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.math.PrimitiveLongSingleton import PrimitiveLongSingleton
; from org.allbinary.logic.math.ScaleFactorFactory import ScaleFactorFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
; from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper

