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
; package org.allbinary.game.score.displayable
(import __future__ [annotations])
(import time)
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.thread.ARunnable [ARunnable])
(defclass [java_inherited_overloads] HighScoreRunnable [ARunnable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "highScoresCanvas" None))
    None)
  (defn _init_fields [self]
    (when (not-in "highScoresCanvas" (vars self))
      (setv self.highScoresCanvas None))
    None)
  (defn __init__ [self #^ HighScoresCanvas highScoresCanvas]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.highScoresCanvas highScoresCanvas)
    None)
  (defn run [self]
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.logic.ABSystemWrapper [ABSystemWrapper])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (setv logUtil (LogUtil.getInstance))
    (setv highScoresCanvas self.highScoresCanvas)
    (try
      (setv isHTML (java_predicate J2MEUtil "isHTML"))
      (when (not isHTML)
        (while (not highScoresCanvas.hasPainted)
          None)
        (setv highScoresCanvas.hasPainted False))
      (setv stringMaker (StringMaker))
      (setv systemWrapper (ABSystemWrapper.getInstance))
      (setv currentTimeMillis (systemWrapper.currentTimeMillis))
      (logUtil.putF (str (. (stringMaker.append "HighScoresCanvas - Request repaint to be sure: ") (appendlong currentTimeMillis))) self commonStrings.RUN)
      (highScoresCanvas.repaintBehavior.onChangeRepaint highScoresCanvas)
      (when (not isHTML)
        (while (not highScoresCanvas.hasPainted)
          None))
      (stringMaker.delete 0 (stringMaker.length))
      (logUtil.putF (str (. (stringMaker.append "HighScoresCanvas - Now that the canvas has completed repaint go ahead and fetch the scores: ") (appendlong currentTimeMillis))) self commonStrings.RUN)
      (highScoresCanvas.executeUpdate)
      (except [e Exception]
        (logUtil.put commonStrings.EXCEPTION self commonStrings.RUN e)))
    None))

; from org.allbinary.J2MEUtil import J2MEUtil
; from org.allbinary.logic.ABSystemWrapper import ABSystemWrapper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings

