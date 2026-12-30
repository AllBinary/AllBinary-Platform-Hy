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
; package org.allbinary.game.score
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass HighScoreCommandsBaseFactory []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "HIGH_SCORE_COMMANDS" (vars self))
      (setv self.HIGH_SCORE_COMMANDS None))
    None)
  (defn __init__ [self #^ (get list Command) HIGH_SCORE_COMMANDS]
    (import javax.microedition.lcdui.Command [Command])
    (__class__._init_fields self)
    (setv self.HIGH_SCORE_COMMANDS HIGH_SCORE_COMMANDS)
    None)
  (defn isHighScoreCommand [self #^ Command command]
    (import javax.microedition.lcdui.Command [Command])
    (for [index (range (if (and (<= (setx _jw (- (len self.HIGH_SCORE_COMMANDS) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (when (is command (get self.HIGH_SCORE_COMMANDS index))
        (return True)))
    (return False))
  (defn getIndex [self #^ Command command]
    (import javax.microedition.lcdui.Command [Command])
    (for [index (range (if (and (<= (setx _jw (- (len self.HIGH_SCORE_COMMANDS) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (when (is command (get self.HIGH_SCORE_COMMANDS index))
        (return index)))
    (raise (Exception "No Such Command"))))

; from javax.microedition.lcdui.Command import Command
; from org.allbinary.J2MEUtil import J2MEUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil

