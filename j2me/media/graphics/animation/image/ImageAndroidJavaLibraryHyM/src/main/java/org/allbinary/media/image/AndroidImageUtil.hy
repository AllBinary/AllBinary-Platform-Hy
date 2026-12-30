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
; package org.allbinary.media.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AndroidImageUtil []
  (setv #^ AndroidImageUtil instance None)
  (defn [staticmethod] getInstance []
    (return AndroidImageUtil.instance))
  (defn paintBitmap [self #^ Bitmap bitmap #^ Bitmap originalBitmap #^ Paint paint]
    (import android.graphics.Bitmap [Bitmap])
    (import android.graphics.Canvas [Canvas])
    (import android.graphics.Color [Color])
    (import android.graphics.Paint [Paint])
    (bitmap.eraseColor Color.TRANSPARENT)
    (setv canvas (Canvas))
    (canvas.setBitmap bitmap)
    (canvas.drawBitmap originalBitmap 0.0 0.0 paint)
    None)
  (defn paint [self #^ Image image #^ Image originalImage #^ Paint paint]
    (import android.graphics.Canvas [Canvas])
    (import android.graphics.Color [Color])
    (import android.graphics.Paint [Paint])
    (import javax.microedition.lcdui.Image [Image])
    (import org.microemu.android.device.AndroidImageInterface [AndroidImageInterface])
    (setv androidImage image)
    (. (androidImage.getBitmap) (eraseColor Color.TRANSPARENT))
    (setv canvas (androidImage.getCanvas))
    (setv originalAndroidImage originalImage)
    (canvas.drawBitmap (originalAndroidImage.getBitmap) 0.0 0.0 paint)
    None)
  (defn rotate [self #^ Image image #^ Image originalImage #^ Matrix matrix #^ Paint paint]
    (import android.graphics.Canvas [Canvas])
    (import android.graphics.Color [Color])
    (import android.graphics.Matrix [Matrix])
    (import android.graphics.Paint [Paint])
    (import javax.microedition.lcdui.Image [Image])
    (import org.microemu.android.device.AndroidImageInterface [AndroidImageInterface])
    (setv androidImage image)
    (. (androidImage.getBitmap) (eraseColor Color.TRANSPARENT))
    (setv canvas (androidImage.getCanvas))
    (canvas.concat matrix)
    (setv originalAndroidImage originalImage)
    (canvas.drawBitmap (originalAndroidImage.getBitmap) 0.0 0.0 paint)
    None))

; from android.graphics.Bitmap import Bitmap
; from android.graphics.Canvas import Canvas
; from android.graphics.Color import Color
; from android.graphics.Matrix import Matrix
; from android.graphics.Paint import Paint
; from javax.microedition.lcdui.Image import Image
; from org.microemu.android.device.AndroidImageInterface import AndroidImageInterface
(defn _AndroidImageUtil_instance []
  (return (AndroidImageUtil)))

(lazy_static AndroidImageUtil "instance" _AndroidImageUtil_instance)

