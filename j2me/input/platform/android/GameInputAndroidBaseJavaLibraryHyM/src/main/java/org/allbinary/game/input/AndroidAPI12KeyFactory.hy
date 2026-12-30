; Generated Code Do Not Modify
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.input.AndroidAPI9KeyFactory [AndroidAPI9KeyFactory])
(defclass [java_inherited_overloads] AndroidAPI12KeyFactory [AndroidAPI9KeyFactory]
  (setv #^ object instance12 None)
  (defn [staticmethod] getAPI12Instance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is AndroidAPI12KeyFactory.instance12 (. (NullUtil.getInstance) NULL_OBJECT))
      (setv AndroidAPI12KeyFactory.instance12 (AndroidAPI12KeyFactory)))
    (return AndroidAPI12KeyFactory.instance12))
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
    (import org.allbinary.game.input.AndroidGameKey [AndroidGameKey])
    (import android.view.KeyEvent [KeyEvent])
    (. (super) (__init__))
    (setv self.KEYCODE_BUTTON_1 (AndroidGameKey KeyEvent.KEYCODE_BUTTON_1 "BUTTON 1"))
    (setv self.KEYCODE_BUTTON_10 (AndroidGameKey KeyEvent.KEYCODE_BUTTON_10 "BUTTON 10"))
    (setv self.KEYCODE_BUTTON_11 (AndroidGameKey KeyEvent.KEYCODE_BUTTON_11 "BUTTON 11"))
    (setv self.KEYCODE_BUTTON_12 (AndroidGameKey KeyEvent.KEYCODE_BUTTON_12 "BUTTON 12"))
    (setv self.KEYCODE_BUTTON_13 (AndroidGameKey KeyEvent.KEYCODE_BUTTON_13 "BUTTON 13"))
    (setv self.KEYCODE_BUTTON_14 (AndroidGameKey KeyEvent.KEYCODE_BUTTON_14 "BUTTON 14"))
    (setv self.KEYCODE_BUTTON_15 (AndroidGameKey KeyEvent.KEYCODE_BUTTON_15 "BUTTON 15"))
    (setv self.KEYCODE_BUTTON_16 (AndroidGameKey KeyEvent.KEYCODE_BUTTON_16 "BUTTON 16"))
    (setv self.KEYCODE_BUTTON_2 (AndroidGameKey KeyEvent.KEYCODE_BUTTON_2 "BUTTON 2"))
    (setv self.KEYCODE_BUTTON_3 (AndroidGameKey KeyEvent.KEYCODE_BUTTON_3 "BUTTON 3"))
    (setv self.KEYCODE_BUTTON_4 (AndroidGameKey KeyEvent.KEYCODE_BUTTON_4 "BUTTON 4"))
    (setv self.KEYCODE_BUTTON_5 (AndroidGameKey KeyEvent.KEYCODE_BUTTON_5 "BUTTON 5"))
    (setv self.KEYCODE_BUTTON_6 (AndroidGameKey KeyEvent.KEYCODE_BUTTON_6 "BUTTON 6"))
    (setv self.KEYCODE_BUTTON_7 (AndroidGameKey KeyEvent.KEYCODE_BUTTON_7 "BUTTON 7"))
    (setv self.KEYCODE_BUTTON_8 (AndroidGameKey KeyEvent.KEYCODE_BUTTON_8 "BUTTON 8"))
    (setv self.KEYCODE_BUTTON_9 (AndroidGameKey KeyEvent.KEYCODE_BUTTON_9 "BUTTON 9"))
    None))

; from android.view.KeyEvent import KeyEvent
; from org.allbinary.logic.NullUtil import NullUtil
(defn _AndroidAPI12KeyFactory_instance12 []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static AndroidAPI12KeyFactory "instance12" _AndroidAPI12KeyFactory_instance12)

