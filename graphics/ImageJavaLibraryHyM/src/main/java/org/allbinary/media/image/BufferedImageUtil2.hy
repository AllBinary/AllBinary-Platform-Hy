; Generated Code Do Not Modify
; package org.allbinary.media.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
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
  (defn createSpriteImage [self #^ (get list BufferedImage) bufferedImageArray]
    (setv columns (len bufferedImageArray))
    (setv max columns)
    (setv rows 0)
    (when (< (len bufferedImageArray) columns)
      (setv columns (len bufferedImageArray)))
    (setv rows (java_idiv (len bufferedImageArray) columns))
    (when (!= (java_irem (len bufferedImageArray) columns) 0)
      (setv rows (if (!= rows 2147483647) (+ rows 1) (- 2147483648))))
    (setv bufferedImage (self.imageUtil.create (* (. (get bufferedImageArray 0) (getWidth None)) columns) (* (. (get bufferedImageArray 0) (getHeight None)) rows)))
    (setv g (bufferedImage.createGraphics))
    (setv columnIndex 0)
    (setv rowIndex 0)
    (for [index (range 0 (len bufferedImageArray))]
      (when (and (!= (java_idiv index max) 0) (= (java_irem index max) 0))
        (setv rowIndex (if (!= rowIndex 2147483647) (+ rowIndex 1) (- 2147483648)))
        (setv columnIndex 0))
      (g.drawImage (get bufferedImageArray index) (* (. (get bufferedImageArray index) (getWidth None)) columnIndex) (* (. (get bufferedImageArray index) (getHeight None)) rowIndex) (. (get bufferedImageArray index) (getWidth None)) (. (get bufferedImageArray index) (getHeight None)) None)
      (setv columnIndex (if (!= columnIndex 2147483647) (+ columnIndex 1) (- 2147483648))))
    (g.dispose)
    (return bufferedImage)))

; from java.awt.Graphics2D import Graphics2D
; from java.awt.image.BufferedImage import BufferedImage
(import org.allbinary.media.image.ImageUtil [ImageUtil])
(defn _BufferedImageUtil2_instance []
  (return (BufferedImageUtil2)))

(lazy_static BufferedImageUtil2 "instance" _BufferedImageUtil2_instance)

