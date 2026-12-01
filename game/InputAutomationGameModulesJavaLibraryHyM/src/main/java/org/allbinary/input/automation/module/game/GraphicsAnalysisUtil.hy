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
; package org.allbinary.input.automation.module.game
(import __future__ [annotations])
(defclass GraphicsAnalysisUtil []
  (setv #^ int MAX 122)
  (defn __init__ [self]
    None)
  (defn [staticmethod] getNominator [bufferedImage min_x max_x y]
    (import org.allbinary.graphics.color.ColorCacheFactory [ColorCacheFactory])
    (import org.allbinary.graphics.color.ColorCacheable [ColorCacheable])
    (import org.allbinary.logic.util.cache.AutomaticCacheInterface [AutomaticCacheInterface])
    (for [index (range (int max_x) (int min_x) (- 1))]
      (setv colorInteger (str (bufferedImage.getRGB index (int y))))
      (setv automaticCacheInterface (ColorCacheFactory.getInstance))
      (setv colorCacheable (automaticCacheInterface.get colorInteger))
      (setv color (colorCacheable.getColor))
      (if (and (< (color.getRed) GraphicsAnalysisUtil.MAX) (< (color.getGreen) GraphicsAnalysisUtil.MAX) (< (color.getBlue) GraphicsAnalysisUtil.MAX))
        None
        (return (- index (int min_x)))))
    (return 0.0)))

; from java.awt.Color import Color
; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.graphics.color.ColorCacheFactory import ColorCacheFactory
; from org.allbinary.graphics.color.ColorCacheable import ColorCacheable
; from org.allbinary.logic.util.cache.AutomaticCacheInterface import AutomaticCacheInterface

