; Generated Code Do Not Modify
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.input.AndroidKeyFactory [AndroidKeyFactory])
(defclass [java_inherited_overloads] AndroidAPI9KeyFactory [AndroidKeyFactory]
  (setv #^ object instance None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is AndroidAPI9KeyFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv AndroidAPI9KeyFactory.instance (AndroidAPI9KeyFactory)))
    (return AndroidAPI9KeyFactory.instance))
  (defn __init__ [self]
    (import org.allbinary.game.input.AndroidGameKey [AndroidGameKey])
    (import org.allbinary.game.input.AndroidGameKey [AndroidGameKey])
    (import org.allbinary.game.input.AndroidGameKey [AndroidGameKey])
    (import org.allbinary.game.input.AndroidGameKey [AndroidGameKey])
    (import org.allbinary.game.input.AndroidGameKey [AndroidGameKey])
    (import org.allbinary.game.input.AndroidGameKey [AndroidGameKey])
    (import org.allbinary.game.input.AndroidGameKey [AndroidGameKey])
    (import org.allbinary.game.input.AndroidGameKey [AndroidGameKey])
    (import org.allbinary.game.input.AndroidGameKey [AndroidGameKey])
    (import org.allbinary.game.input.AndroidGameKey [AndroidGameKey])
    (import org.allbinary.game.input.AndroidGameKey [AndroidGameKey])
    (import org.allbinary.game.input.AndroidGameKey [AndroidGameKey])
    (import org.allbinary.game.input.AndroidGameKey [AndroidGameKey])
    (import org.allbinary.game.input.AndroidGameKey [AndroidGameKey])
    (import org.allbinary.game.input.AndroidGameKey [AndroidGameKey])
    (import android.view.KeyEvent [KeyEvent])
    (. (super) (__init__))
    (setv self.KEYCODE_BUTTON_L1 (AndroidGameKey KeyEvent.KEYCODE_BUTTON_L1 "BUTTON L1"))
    (setv self.KEYCODE_BUTTON_R1 (AndroidGameKey KeyEvent.KEYCODE_BUTTON_R1 "BUTTON R1"))
    (setv self.KEYCODE_BUTTON_THUMBR (AndroidGameKey KeyEvent.KEYCODE_BUTTON_THUMBR "BUTTON THUMBR"))
    (setv self.KEYCODE_BUTTON_THUMBL (AndroidGameKey KeyEvent.KEYCODE_BUTTON_THUMBL "BUTTON THUMBL"))
    (setv self.KEYCODE_BUTTON_START (AndroidGameKey KeyEvent.KEYCODE_BUTTON_START "BUTTON START"))
    (setv self.KEYCODE_BUTTON_MODE (AndroidGameKey KeyEvent.KEYCODE_BUTTON_MODE "BUTTON MODE"))
    (setv self.KEYCODE_BUTTON_B (AndroidGameKey KeyEvent.KEYCODE_BUTTON_B "BUTTON B"))
    (setv self.KEYCODE_BUTTON_A (AndroidGameKey KeyEvent.KEYCODE_BUTTON_A "BUTTON A"))
    (setv self.KEYCODE_BUTTON_X (AndroidGameKey KeyEvent.KEYCODE_BUTTON_X "BUTTON X"))
    (setv self.KEYCODE_BUTTON_Y (AndroidGameKey KeyEvent.KEYCODE_BUTTON_Y "BUTTON Y"))
    (setv self.KEYCODE_BUTTON_L2 (AndroidGameKey KeyEvent.KEYCODE_BUTTON_L2 "BUTTON L2"))
    (setv self.KEYCODE_BUTTON_R2 (AndroidGameKey KeyEvent.KEYCODE_BUTTON_R2 "BUTTON R2"))
    (setv self.KEYCODE_BUTTON_SELECT (AndroidGameKey KeyEvent.KEYCODE_BUTTON_SELECT "BUTTON SELECT"))
    (setv self.KEYCODE_BUTTON_C (AndroidGameKey KeyEvent.KEYCODE_BUTTON_C "BUTTON C"))
    (setv self.KEYCODE_BUTTON_Z (AndroidGameKey KeyEvent.KEYCODE_BUTTON_Z "BUTTON Z"))
    None))

; from android.view.KeyEvent import KeyEvent
; from org.allbinary.logic.NullUtil import NullUtil
(defn _AndroidAPI9KeyFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static AndroidAPI9KeyFactory "instance" _AndroidAPI9KeyFactory_instance)

