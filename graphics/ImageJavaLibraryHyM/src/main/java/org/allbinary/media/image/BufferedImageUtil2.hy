; Generated Code Do Not Modify
; package org.allbinary.media.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BufferedImageUtil2 []
  (setv #^ BufferedImageUtil2 instance None)
  (defn _init_fields [self]
    (setv self.imageUtil (ImageUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return BufferedImageUtil2.instance))
  (defn createSpriteImage [self bufferedImageArray]
    (setv columns (len bufferedImageArray))
    (setv max columns)
    (setv rows 0)
    (when (< (len bufferedImageArray) columns)
      (setv columns (len bufferedImageArray)))
    (setv rows (int (/ (len bufferedImageArray) columns)))
    (when (!= (% (len bufferedImageArray) columns) 0)
      (+= rows 1))
    (setv bufferedImage (self.imageUtil.create (* (. (get bufferedImageArray 0) (getWidth None)) columns) (* (. (get bufferedImageArray 0) (getHeight None)) rows)))
    (setv g (bufferedImage.createGraphics))
    (setv columnIndex 0)
    (setv rowIndex 0)
    (for [index (range 0 (len bufferedImageArray))]
      (when (and (!= (int (/ index max)) 0) (= (% index max) 0))
        (+= rowIndex 1)
        (setv columnIndex 0))
      (g.drawImage (get bufferedImageArray index) (* (. (get bufferedImageArray index) (getWidth None)) columnIndex) (* (. (get bufferedImageArray index) (getHeight None)) rowIndex) (. (get bufferedImageArray index) (getWidth None)) (. (get bufferedImageArray index) (getHeight None)) None)
      (+= columnIndex 1))
    (g.dispose)
    (return bufferedImage)))

; from java.awt.Graphics2D import Graphics2D
; from java.awt.image.BufferedImage import BufferedImage
(import org.allbinary.media.image.ImageUtil [ImageUtil])
(defn _BufferedImageUtil2_instance []
  (return (BufferedImageUtil2)))

(lazy_static BufferedImageUtil2 "instance" _BufferedImageUtil2_instance)

