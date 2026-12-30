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
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameKeyFactory []
  (setv #^ object instance None)
  (defn _init_fields [self]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (setv self.NONE (GameKey (- (& (+ (- (. (InputFactory.getInstance) MAX) 1) 0x80000000) 0xffffffff) 0x80000000) "None"))
    (setv self.UP (GameKey Canvas.UP (. (CommonPhoneStrings.getInstance) UP)))
    (setv self.DOWN (GameKey Canvas.DOWN (. (CommonPhoneStrings.getInstance) DOWN)))
    (setv self.LEFT (GameKey Canvas.LEFT (. (CommonPhoneStrings.getInstance) LEFT)))
    (setv self.RIGHT (GameKey Canvas.RIGHT (. (CommonPhoneStrings.getInstance) RIGHT)))
    (setv self.KEY_POUND (GameKey Canvas.KEY_POUND "POUND"))
    (setv self.KEY_STAR (GameKey Canvas.KEY_STAR "STAR"))
    (setv self.KEY_NUM0 (GameKey Canvas.KEY_NUM0 (. (CommonPhoneStrings.getInstance) ZERO)))
    (setv self.KEY_NUM1 (GameKey Canvas.KEY_NUM1 (. (CommonPhoneStrings.getInstance) ONE)))
    (setv self.KEY_NUM2 (GameKey Canvas.KEY_NUM2 (. (CommonPhoneStrings.getInstance) TWO)))
    (setv self.KEY_NUM3 (GameKey Canvas.KEY_NUM3 (. (CommonPhoneStrings.getInstance) THREE)))
    (setv self.KEY_NUM4 (GameKey Canvas.KEY_NUM4 (. (CommonPhoneStrings.getInstance) FOUR)))
    (setv self.KEY_NUM5 (GameKey Canvas.KEY_NUM5 (. (CommonPhoneStrings.getInstance) FIVE)))
    (setv self.KEY_NUM6 (GameKey Canvas.KEY_NUM6 (. (CommonPhoneStrings.getInstance) SIX)))
    (setv self.KEY_NUM7 (GameKey Canvas.KEY_NUM7 (. (CommonPhoneStrings.getInstance) SEVEN)))
    (setv self.KEY_NUM8 (GameKey Canvas.KEY_NUM8 (. (CommonPhoneStrings.getInstance) EIGHT)))
    (setv self.KEY_NUM9 (GameKey Canvas.KEY_NUM9 (. (CommonPhoneStrings.getInstance) NINE)))
    (setv self.GAME_A (GameKey Canvas.GAME_A "Game A"))
    (setv self.GAME_B (GameKey Canvas.GAME_B "Game B"))
    (setv self.GAME_C (GameKey Canvas.GAME_C "Game C"))
    (setv self.GAME_D (GameKey Canvas.GAME_D "Game D"))
    (setv self.FIRE (GameKey Canvas.FIRE (. (CommonPhoneStrings.getInstance) FIRE)))
    (setv self.LEVEL_DOWN (GameKey (- (& (+ Canvas.KEY_NUM9 1 0x80000000) 0xffffffff) 0x80000000) "Cheat Level Up"))
    (setv self.LEVEL_UP (GameKey (- (& (+ Canvas.KEY_NUM9 2 0x80000000) 0xffffffff) 0x80000000) "Cheat Level Down"))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is GameKeyFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv GameKeyFactory.instance (GameKeyFactory)))
    (return GameKeyFactory.instance)))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
(import org.allbinary.game.input.GameKey [GameKey])
(import org.allbinary.game.input.InputFactory [InputFactory])
(defn _GameKeyFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static GameKeyFactory "instance" _GameKeyFactory_instance)

