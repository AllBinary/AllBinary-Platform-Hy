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
(defclass PCKeyFactory []
  (setv #^ PCKeyFactory SINGLETON None)
  (defn _init_fields [self]
    (import org.allbinary.math.PositionStrings [PositionStrings])
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv self.keyEventWrapper (ABKeyEventWrapper.getInstance))
    (setv self.UNKNOWN (PCGameKey self.keyEventWrapper.VK_UNDEFINED "UNKNOWN"))
    (setv self.ENTER (PCGameKey self.keyEventWrapper.VK_ENTER "Enter"))
    (setv self._A (PCGameKey self.keyEventWrapper.VK_A "A"))
    (setv self._B (PCGameKey self.keyEventWrapper.VK_B "B"))
    (setv self._C (PCGameKey self.keyEventWrapper.VK_C "C"))
    (setv self._D (PCGameKey self.keyEventWrapper.VK_D "D"))
    (setv self._E (PCGameKey self.keyEventWrapper.VK_E "E"))
    (setv self._F (PCGameKey self.keyEventWrapper.VK_F "F"))
    (setv self._G (PCGameKey self.keyEventWrapper.VK_G "G"))
    (setv self._H (PCGameKey self.keyEventWrapper.VK_H "H"))
    (setv self._I (PCGameKey self.keyEventWrapper.VK_I "I"))
    (setv self._J (PCGameKey self.keyEventWrapper.VK_J "J"))
    (setv self._K (PCGameKey self.keyEventWrapper.VK_K "K"))
    (setv self._L (PCGameKey self.keyEventWrapper.VK_L "L"))
    (setv self._M (PCGameKey self.keyEventWrapper.VK_M "M"))
    (setv self._N (PCGameKey self.keyEventWrapper.VK_N "N"))
    (setv self._O (PCGameKey self.keyEventWrapper.VK_O "O"))
    (setv self._P (PCGameKey self.keyEventWrapper.VK_P "P"))
    (setv self._Q (PCGameKey self.keyEventWrapper.VK_Q "Q"))
    (setv self._R (PCGameKey self.keyEventWrapper.VK_R "R"))
    (setv self._S (PCGameKey self.keyEventWrapper.VK_S "S"))
    (setv self._T (PCGameKey self.keyEventWrapper.VK_T "T"))
    (setv self._U (PCGameKey self.keyEventWrapper.VK_U "U"))
    (setv self._V (PCGameKey self.keyEventWrapper.VK_V "V"))
    (setv self._W (PCGameKey self.keyEventWrapper.VK_W "W"))
    (setv self._X (PCGameKey self.keyEventWrapper.VK_X "X"))
    (setv self._Y (PCGameKey self.keyEventWrapper.VK_Y "Y"))
    (setv self._Z (PCGameKey self.keyEventWrapper.VK_Z "Z"))
    (setv self.a (PCGameKey 97 "a"))
    (setv self.b (PCGameKey 98 "b"))
    (setv self.c (PCGameKey 99 "c"))
    (setv self.d (PCGameKey 100 "d"))
    (setv self.e (PCGameKey 101 "e"))
    (setv self.f (PCGameKey 102 "f"))
    (setv self.g (PCGameKey 103 "g"))
    (setv self.h (PCGameKey 104 "h"))
    (setv self.i (PCGameKey 105 "i"))
    (setv self.j (PCGameKey 106 "j"))
    (setv self.k (PCGameKey 107 "k"))
    (setv self.l (PCGameKey 108 "l"))
    (setv self.m (PCGameKey 109 "m"))
    (setv self.n (PCGameKey 110 "n"))
    (setv self.o (PCGameKey 111 "o"))
    (setv self.p (PCGameKey 112 "p"))
    (setv self.q (PCGameKey 113 "q"))
    (setv self.r (PCGameKey 114 "r"))
    (setv self.s (PCGameKey 115 "s"))
    (setv self.t (PCGameKey 116 "t"))
    (setv self.u (PCGameKey 117 "u"))
    (setv self.v (PCGameKey 118 "v"))
    (setv self.w (PCGameKey 119 "w"))
    (setv self.x (PCGameKey 120 (. (PositionStrings.getInstance) X)))
    (setv self.y (PCGameKey 121 (. (PositionStrings.getInstance) Y)))
    (setv self.z (PCGameKey 122 "z"))
    (setv self.ZERO (PCGameKey self.keyEventWrapper.VK_0 (. (CommonPhoneStrings.getInstance) ZERO)))
    (setv self.ONE (PCGameKey self.keyEventWrapper.VK_1 (. (CommonPhoneStrings.getInstance) ONE)))
    (setv self.TWO (PCGameKey self.keyEventWrapper.VK_2 (. (CommonPhoneStrings.getInstance) TWO)))
    (setv self.THREE (PCGameKey self.keyEventWrapper.VK_3 (. (CommonPhoneStrings.getInstance) THREE)))
    (setv self.FOUR (PCGameKey self.keyEventWrapper.VK_4 (. (CommonPhoneStrings.getInstance) FOUR)))
    (setv self.FIVE (PCGameKey self.keyEventWrapper.VK_5 (. (CommonPhoneStrings.getInstance) FIVE)))
    (setv self.SIX (PCGameKey self.keyEventWrapper.VK_6 (. (CommonPhoneStrings.getInstance) SIX)))
    (setv self.SEVEN (PCGameKey self.keyEventWrapper.VK_7 (. (CommonPhoneStrings.getInstance) SEVEN)))
    (setv self.EIGHT (PCGameKey self.keyEventWrapper.VK_8 (. (CommonPhoneStrings.getInstance) EIGHT)))
    (setv self.NINE (PCGameKey self.keyEventWrapper.VK_9 (. (CommonPhoneStrings.getInstance) NINE)))
    (setv self.DPAD_UP (PCGameKey self.keyEventWrapper.VK_UP (. (CommonPhoneStrings.getInstance) UP)))
    (setv self.DPAD_DOWN (PCGameKey self.keyEventWrapper.VK_DOWN (. (CommonPhoneStrings.getInstance) DOWN)))
    (setv self.DPAD_LEFT (PCGameKey self.keyEventWrapper.VK_LEFT (. (CommonPhoneStrings.getInstance) LEFT)))
    (setv self.DPAD_RIGHT (PCGameKey self.keyEventWrapper.VK_RIGHT (. (CommonPhoneStrings.getInstance) RIGHT)))
    (setv self.DPAD_UP2 self.DPAD_UP)
    (setv self.DPAD_DOWN2 self.DPAD_DOWN)
    (setv self.DPAD_LEFT2 self.DPAD_LEFT)
    (setv self.DPAD_RIGHT2 self.DPAD_RIGHT)
    (setv self.COMMA (PCGameKey self.keyEventWrapper.VK_COMMA "COMMA"))
    (setv self.SPACE (PCGameKey self.keyEventWrapper.VK_SPACE "SPACE"))
    (setv self.DEL (PCGameKey self.keyEventWrapper.VK_DELETE "DEL"))
    (setv self.STAR (PCGameKey 42 (. (CommonPhoneStrings.getInstance) STAR)))
    (setv self.QUESTION (PCGameKey 47 "?"))
    (setv self.PERIOD (PCGameKey self.keyEventWrapper.VK_PERIOD (. (CommonSeps.getInstance) PERIOD)))
    (setv self.ESCAPE (PCGameKey self.keyEventWrapper.VK_ESCAPE "Esc"))
    (setv self.BACK_SPACE (PCGameKey self.keyEventWrapper.VK_BACK_SPACE "Backspace"))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return PCKeyFactory.SINGLETON))
  (defn isSubmission [self #^ Input input]
    (when (is input self.ENTER)
      (return True))
    (return False))
  (defn isDelete [self #^ Input input]
    (when (is input self.DEL)
      (return True))
    (return False))
  (defn isBackSpace [self #^ Input input]
    (when (is input self.BACK_SPACE)
      (return True))
    (return False))
  (defn isUp [self #^ Input input]
    (when (or (is input self.DPAD_UP) (is input self.DPAD_UP2))
      (return True))
    (return False))
  (defn isDown [self #^ Input input]
    (when (or (is input self.DPAD_DOWN) (is input self.DPAD_DOWN2))
      (return True))
    (return False))
  (defn isLeft [self #^ Input input]
    (when (or (is input self.DPAD_LEFT) (is input self.DPAD_LEFT2))
      (return True))
    (return False))
  (defn isRight [self #^ Input input]
    (when (or (is input self.DPAD_RIGHT) (is input self.DPAD_RIGHT2))
      (return True))
    (return False))
  (defn isEnter [self #^ Input input]
    (when (is input self.ENTER)
      (return True))
    (return False)))

; from org.allbinary.math.PositionStrings import PositionStrings
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
; from org.allbinary.string.CommonSeps import CommonSeps
(import org.allbinary.game.input.ABKeyEventWrapper [ABKeyEventWrapper])
(import org.allbinary.game.input.PCGameKey [PCGameKey])
(defn _PCKeyFactory_SINGLETON []
  (return (PCKeyFactory)))

(lazy_static PCKeyFactory "SINGLETON" _PCKeyFactory_SINGLETON)

