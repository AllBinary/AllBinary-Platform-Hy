; Generated Code Do Not Modify
; package org.allbinary.graphics.displayable
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ScreenRelationalUtil []
  (setv #^ ScreenRelationalUtil instance None)
  (defn [staticmethod] getInstance []
    (return ScreenRelationalUtil.instance))
  (defn getScaleImage [self #^ Image image]
    (import javax.microedition.lcdui.Image [Image])
    (return (self.getScaleWH (image.getWidth) (image.getHeight))))
  (defn getScaleWH [self #^ int aWidth #^ int aHeight]
    (return (self.getScaleWHA aWidth aHeight 20)))
  (defn getScaleWHA [self #^ int aWidth #^ int aHeight #^ int add]
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (setv displayInfoSingleton (DisplayInfoSingleton.getInstance))
    (setv last (displayInfoSingleton.getLast))
    (setv width (float (get last displayInfoSingleton.WIDTH)))
    (setv height (float (get last displayInfoSingleton.HEIGHT)))
    (setv largestSize width)
    (when (< largestSize height)
      (setv largestSize height))
    (setv scale (if (float aWidth) (/ largestSize (float aWidth)) (java_fdiv largestSize (float aWidth))))
    (return scale))
  (defn getScaledHeight [self #^ int aWidth #^ int aHeight]
    (return (java_d2i (* (self.getScaleWH aWidth aHeight) (float aHeight)))))
  (defn getScaledHeightAdd [self #^ int aWidth #^ int aHeight #^ int add]
    (return (java_d2i (* (self.getScaleWHA aWidth aHeight add) (float aHeight))))))

; from javax.microedition.lcdui.Image import Image
(defn _ScreenRelationalUtil_instance []
  (return (ScreenRelationalUtil)))

(lazy_static ScreenRelationalUtil "instance" _ScreenRelationalUtil_instance)

