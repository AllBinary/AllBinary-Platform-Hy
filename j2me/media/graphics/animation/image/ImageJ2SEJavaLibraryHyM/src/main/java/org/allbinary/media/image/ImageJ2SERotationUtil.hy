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
(import math)
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageJ2SERotationUtil []
  (setv #^ ImageJ2SERotationUtil instance None)
  (defn _init_fields [self]
    (setv self.imageUtil (ImageUtil.getInstance))
    (setv self.imageJ2SEUtil (ImageJ2SEUtil.getInstance))
    (setv self.TWO_PIE (* 2 math.pi))
    None)
  (defn [staticmethod] getInstance []
    (return ImageJ2SERotationUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getRotatedImage [self bufferedImage totalAngle]
    (return (self.getRotatedImageRadians bufferedImage (/ (* self.TWO_PIE (float totalAngle)) 360.0))))
  (defn getRotatedImageRadians [self bufferedImage radians]
    (setv newBufferedImage (self.imageUtil.create (bufferedImage.getWidth None) (bufferedImage.getHeight None)))
    (return (self.drawRotatedImageRadians bufferedImage newBufferedImage (newBufferedImage.createGraphics) radians)))
  (defn drawRotatedImageRadians [self bufferedImage newBufferedImage g radians]
    (g.rotate radians (java_divide (newBufferedImage.getWidth None) 2) (java_divide (newBufferedImage.getHeight None) 2))
    (g.drawImage bufferedImage 0 0 (bufferedImage.getWidth None) (bufferedImage.getHeight None) None)
    (g.dispose)
    (return newBufferedImage))
  (defn rotateImage [self bufferedImage newBufferedImage totalAngle]
    (setv g (newBufferedImage.createGraphics))
    (g.setBackground self.imageJ2SEUtil.TRANSPARENT_COLOR)
    (g.clearRect 0 0 (newBufferedImage.getWidth) (newBufferedImage.getHeight))
    (return (self.drawRotatedImageRadians bufferedImage newBufferedImage g (/ (* self.TWO_PIE (float totalAngle)) 360.0))))
  (defn createRotatedImage [self bufferedImage newBufferedImage totalAngle]
    (setv g (newBufferedImage.createGraphics))
    (return (self.drawRotatedImageRadians bufferedImage newBufferedImage g (/ (* self.TWO_PIE (float totalAngle)) 360.0))))
  (defn getRotatedImages [self bufferedImage numberOfFrames totalAngle]
    (setv bufferedImageArray (* [None] numberOfFrames))
    (setv arc (/ (* self.TWO_PIE (float totalAngle)) 360.0))
    (setv size (len bufferedImageArray))
    (for [index (range 0 size)]
      (setv radians (* (/ arc (float size)) (float index)))
      (setv (get bufferedImageArray index) (self.getRotatedImageRadians bufferedImage radians)))
    (return bufferedImageArray))
  (defn createSpriteImage [self bufferedImageArray]
    (setv columns 9)
    (setv rows 0)
    (setv size (len bufferedImageArray))
    (when (< size columns)
      (setv columns size))
    (setv rows (int (/ size columns)))
    (when (!= (% size columns) 0)
      (+= rows 1))
    (setv firstBufferedImage (get bufferedImageArray 0))
    (setv bufferedImage (self.imageUtil.create (* (firstBufferedImage.getWidth None) columns) (* (firstBufferedImage.getHeight None) rows)))
    (setv g (bufferedImage.createGraphics))
    (setv columnIndex 0)
    (setv rowIndex 0)
    (setv nextBufferedImage None)
    (for [index (range 0 size)]
      (when (and (!= (int (/ index 9)) 0) (= (% index 9) 0))
        (+= rowIndex 1)
        (setv columnIndex 0))
      (setv nextBufferedImage (get bufferedImageArray index))
      (g.drawImage nextBufferedImage (* (nextBufferedImage.getWidth None) columnIndex) (* (nextBufferedImage.getHeight None) rowIndex) (nextBufferedImage.getWidth None) (nextBufferedImage.getHeight None) None)
      (+= columnIndex 1))
    (g.dispose)
    (return bufferedImage)))

; from java.awt.Graphics2D import Graphics2D
; from java.awt.Image import Image
; from java.awt.image.BufferedImage import BufferedImage
(import org.allbinary.media.image.ImageUtil [ImageUtil])
(import org.allbinary.media.image.ImageJ2SEUtil [ImageJ2SEUtil])
(defn _ImageJ2SERotationUtil_instance []
  (return (ImageJ2SERotationUtil)))

(lazy_static ImageJ2SERotationUtil "instance" _ImageJ2SERotationUtil_instance)

