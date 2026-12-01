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
; package org.allbinary.graphics.opengles
(import __future__ [annotations])
(defclass OpenGLESStrings []
  (defn set [self gl]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (raise (RuntimeError)))
  (defn initFont [self gl width height]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (raise (RuntimeError)))
  (defn update [self gl width height]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (raise (RuntimeError)))
  (defn drawChar [self gl graphics character x y anchor]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (raise (RuntimeError)))
  (defn drawChars [self gl graphics data offset length x y anchor]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (raise (RuntimeError)))
  (defn drawString [self gl graphics string x y anchor]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (raise (RuntimeError)))
  (defn drawSubstring [self gl graphics string offset len_ x y anchor]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (raise (RuntimeError)))
  (defn charWidth [self ch]
    (raise (RuntimeError)))
  (defn charsWidth [self ch offset length]
    (raise (RuntimeError)))
  (defn stringWidth_j1 [self string]
    (raise (RuntimeError)))
  (defn stringWidth_j3 [self string offset len_]
    (raise (RuntimeError)))
  (defn stringWidth [self #* args]
    (setv implementation (__class__.__dict__.get (+ "stringWidth_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (stringWidth #* args)))))

; from javax.microedition.khronos.opengles.GL10 import GL10
; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics

