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
    (setv self.UNKNOWN (PCGameKey 254 "UNKNOWN"))
    (setv self.ENTER (PCGameKey 13 "Enter"))
    (setv self._A (PCGameKey 65 "A"))
    (setv self._B (PCGameKey 66 "B"))
    (setv self._C (PCGameKey 67 "C"))
    (setv self._D (PCGameKey 68 "D"))
    (setv self._E (PCGameKey 69 "E"))
    (setv self._F (PCGameKey 70 "F"))
    (setv self._G (PCGameKey 71 "G"))
    (setv self._H (PCGameKey 72 "H"))
    (setv self._I (PCGameKey 73 "I"))
    (setv self._J (PCGameKey 74 "J"))
    (setv self._K (PCGameKey 75 "K"))
    (setv self._L (PCGameKey 76 "L"))
    (setv self._M (PCGameKey 77 "M"))
    (setv self._N (PCGameKey 78 "N"))
    (setv self._O (PCGameKey 79 "O"))
    (setv self._P (PCGameKey 80 "P"))
    (setv self._Q (PCGameKey 81 "Q"))
    (setv self._R (PCGameKey 82 "R"))
    (setv self._S (PCGameKey 83 "S"))
    (setv self._T (PCGameKey 84 "T"))
    (setv self._U (PCGameKey 85 "U"))
    (setv self._V (PCGameKey 86 "V"))
    (setv self._W (PCGameKey 87 "W"))
    (setv self._X (PCGameKey 88 "X"))
    (setv self._Y (PCGameKey 89 "Y"))
    (setv self._Z (PCGameKey 90 "Z"))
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
    (setv self.ZERO (PCGameKey 48 (. (CommonPhoneStrings.getInstance) ZERO)))
    (setv self.ONE (PCGameKey 49 (. (CommonPhoneStrings.getInstance) ONE)))
    (setv self.TWO (PCGameKey 50 (. (CommonPhoneStrings.getInstance) TWO)))
    (setv self.THREE (PCGameKey 51 (. (CommonPhoneStrings.getInstance) THREE)))
    (setv self.FOUR (PCGameKey 52 (. (CommonPhoneStrings.getInstance) FOUR)))
    (setv self.FIVE (PCGameKey 53 (. (CommonPhoneStrings.getInstance) FIVE)))
    (setv self.SIX (PCGameKey 54 (. (CommonPhoneStrings.getInstance) SIX)))
    (setv self.SEVEN (PCGameKey 55 (. (CommonPhoneStrings.getInstance) SEVEN)))
    (setv self.EIGHT (PCGameKey 56 (. (CommonPhoneStrings.getInstance) EIGHT)))
    (setv self.NINE (PCGameKey 57 (. (CommonPhoneStrings.getInstance) NINE)))
    (setv self.DPAD_UP (PCGameKey 38 (. (CommonPhoneStrings.getInstance) UP)))
    (setv self.DPAD_DOWN (PCGameKey 40 (. (CommonPhoneStrings.getInstance) DOWN)))
    (setv self.DPAD_LEFT (PCGameKey 37 (. (CommonPhoneStrings.getInstance) LEFT)))
    (setv self.DPAD_RIGHT (PCGameKey 39 (. (CommonPhoneStrings.getInstance) RIGHT)))
    (setv self.DPAD_UP2 self.DPAD_UP)
    (setv self.DPAD_DOWN2 self.DPAD_DOWN)
    (setv self.DPAD_LEFT2 self.DPAD_LEFT)
    (setv self.DPAD_RIGHT2 self.DPAD_RIGHT)
    (setv self.COMMA (PCGameKey 44 "COMMA"))
    (setv self.SPACE (PCGameKey 32 "SPACE"))
    (setv self.DEL (PCGameKey 46 "DEL"))
    (setv self.STAR (PCGameKey 42 (. (CommonPhoneStrings.getInstance) STAR)))
    (setv self.QUESTION (PCGameKey 47 "?"))
    (setv self.PERIOD (PCGameKey 46 (. (CommonSeps.getInstance) PERIOD)))
    (setv self.ESCAPE (PCGameKey 27 "Esc"))
    (setv self.BACK_SPACE (PCGameKey 8 "Backspace"))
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
(import org.allbinary.game.input.PCGameKey [PCGameKey])
(defn _PCKeyFactory_SINGLETON []
  (return (PCKeyFactory)))

(lazy_static PCKeyFactory "SINGLETON" _PCKeyFactory_SINGLETON)

