; Generated Code Do Not Modify
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass AndroidNumberKeyToJ2MECanvasNumberKey []
  (setv #^ (get list int) androidtoJavaMicroEditionKeyMap (* [0] 17))
  (defn [staticmethod] init []
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import android.view.KeyEvent [KeyEvent])
    (setv (get AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap KeyEvent.KEYCODE_0) Canvas.KEY_NUM0)
    (setv (get AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap KeyEvent.KEYCODE_1) Canvas.KEY_NUM1)
    (setv (get AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap KeyEvent.KEYCODE_2) Canvas.KEY_NUM2)
    (setv (get AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap KeyEvent.KEYCODE_3) Canvas.KEY_NUM3)
    (setv (get AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap KeyEvent.KEYCODE_4) Canvas.KEY_NUM4)
    (setv (get AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap KeyEvent.KEYCODE_5) Canvas.KEY_NUM5)
    (setv (get AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap KeyEvent.KEYCODE_6) Canvas.KEY_NUM6)
    (setv (get AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap KeyEvent.KEYCODE_7) Canvas.KEY_NUM7)
    (setv (get AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap KeyEvent.KEYCODE_8) Canvas.KEY_NUM8)
    (setv (get AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap KeyEvent.KEYCODE_9) Canvas.KEY_NUM9)
    None)
  (defn __init__ [self]
    None)
  (defn [staticmethod] getKey [#^ int key]
    (when (< key (len AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap))
      (setv value (get AndroidNumberKeyToJ2MECanvasNumberKey.androidtoJavaMicroEditionKeyMap key))
      (when (!= value 0)
        (return value)))
    (return key)))

; from javax.microedition.lcdui.Canvas import Canvas
; from android.view.KeyEvent import KeyEvent

