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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageUnifierUtil []
  (setv #^ ImageUnifierUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.imageUtil (ImageUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return ImageUnifierUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getDefaultConfiguration [self]
    (setv ge (GraphicsEnvironment.getLocalGraphicsEnvironment))
    (setv gd (ge.getDefaultScreenDevice))
    (return (gd.getDefaultConfiguration)))
  (defn getImage [self bufferedImageArray imageUnifierProperties]
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (setv newBufferedImage (self.imageUtil.create (imageUnifierProperties.getWidth) (imageUnifierProperties.getHeight)))
    (setv commonLabels (CommonLabels.getInstance))
    (self.logUtil.putF (+ "Setting Image - " (str commonLabels.WIDTH_LABEL) (str (newBufferedImage.getWidth)) (str commonLabels.HEIGHT_LABEL) (str (newBufferedImage.getHeight))) self "getImage")
    (setv g (newBufferedImage.createGraphics))
    (setv columnIndex 0)
    (setv rowIndex 0)
    (for [index (range 0 (len bufferedImageArray))]
      (setv x (* (int (. (imageUnifierProperties.getImageUnifierCell) (getWidth))) (- (setx columnIndex (+ columnIndex 1)) 1)))
      (setv y (* (int (. (imageUnifierProperties.getImageUnifierCell) (getHeight))) rowIndex))
      (self.logUtil.putF (+ "Adding Image: " (str index) " x: " (str x) " y: " (str y)) self "getImage")
      (g.drawImage (get bufferedImageArray index) x y (int (. (imageUnifierProperties.getImageUnifierCell) (getWidth))) (int (. (imageUnifierProperties.getImageUnifierCell) (getHeight))) None)
      (setv totalColumnsMinusOne (- (int (imageUnifierProperties.getColumns)) 1))
      (when (> columnIndex totalColumnsMinusOne)
        (+= rowIndex 1)
        (setv columnIndex 0)))
    (g.dispose)
    (return newBufferedImage)))

; from java.awt.GraphicsEnvironment import GraphicsEnvironment
; from java.awt.GraphicsDevice import GraphicsDevice
; from java.awt.GraphicsConfiguration import GraphicsConfiguration
; from java.awt.Graphics2D import Graphics2D
; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonLabels import CommonLabels
(import org.allbinary.media.image.ImageUtil [ImageUtil])
(defn _ImageUnifierUtil_instance []
  (return (ImageUnifierUtil)))

(lazy_static ImageUnifierUtil "instance" _ImageUnifierUtil_instance)

