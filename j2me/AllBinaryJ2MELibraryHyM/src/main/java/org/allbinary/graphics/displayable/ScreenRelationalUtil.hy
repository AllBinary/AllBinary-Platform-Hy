; Generated Code Do Not Modify
; package org.allbinary.graphics.displayable
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ScreenRelationalUtil []
  (setv #^ ScreenRelationalUtil instance None)
  (defn [staticmethod] getInstance []
    (return ScreenRelationalUtil.instance))
  (defn getScaleImage [self image]
    (import javax.microedition.lcdui.Image [Image])
    (return (self.getScaleWH (image.getWidth) (image.getHeight))))
  (defn getScaleWH [self aWidth aHeight]
    (return (self.getScaleWHA aWidth aHeight 20)))
  (defn getScaleWHA [self aWidth aHeight add]
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (setv displayInfoSingleton (DisplayInfoSingleton.getInstance))
    (setv last (displayInfoSingleton.getLast))
    (setv width (float (get last displayInfoSingleton.WIDTH)))
    (setv height (float (get last displayInfoSingleton.HEIGHT)))
    (setv largestSize width)
    (when (< largestSize height)
      (setv largestSize height))
    (setv scale (/ largestSize (float aWidth)))
    (return scale))
  (defn getScaledHeight [self aWidth aHeight]
    (return (int (* (self.getScaleWH aWidth aHeight) (float aHeight)))))
  (defn getScaledHeightAdd [self aWidth aHeight add]
    (return (int (* (self.getScaleWHA aWidth aHeight add) (float aHeight))))))

; from javax.microedition.lcdui.Image import Image
(defn _ScreenRelationalUtil_instance []
  (return (ScreenRelationalUtil)))

(lazy_static ScreenRelationalUtil "instance" _ScreenRelationalUtil_instance)

