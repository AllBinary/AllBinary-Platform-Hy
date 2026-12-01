; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass SpriteSplitterUtil []
  (setv #^ SpriteSplitterUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonSeps (CommonSeps.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.ANIMATIONS_LABELS ["Row Total:" "Column Total:" "Column Total:" "Row Total:" "Column Total:" "Row Total:"])
    (setv self.DIRECTIONAL_ANIMATIONS "Directional DLRU")
    (setv self.HORIZONTAL_ANIMATIONS "Horizontal Animations")
    (setv self.HORIZONTAL_SPRITE "Horizontal A=R=Y F=C=X")
    (setv self.ROW_NAME ["idle" "walk" "attack" "defeat"])
    (setv self._ROW "_row")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return SpriteSplitterUtil.instance))
  (defn process [self imageProcessorInput totalFrames totalAnimations widthReduction heightReduction increaseWidth increaseHeight spriteType visitor]
    (import org.allbinary.media.image.ImageUtil [ImageUtil])
    (import org.allbinary.media.image.ImageUnifierProperties [ImageUnifierProperties])
    (import org.allbinary.media.image.ImageUnifierCell [ImageUnifierCell])
    (import org.allbinary.media.image.ImageUnifierUtil [ImageUnifierUtil])
    (import org.allbinary.media.image.ImageUtil [ImageUtil])
    (import org.allbinary.media.image.ImageUnifierProperties [ImageUnifierProperties])
    (import org.allbinary.media.image.ImageUnifierCell [ImageUnifierCell])
    (import org.allbinary.media.image.ImageUnifierUtil [ImageUnifierUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv bufferedImage None)
    (setv generatedBufferedImageArray None)
    (setv bufferedImageArray (imageProcessorInput.getBufferedImageArray))
    (for [index (range 0 (len bufferedImageArray))]
      (setv bufferedImage (get bufferedImageArray index))
      (self.logUtil.putF spriteType self self.commonStrings.RUN)
      (cond
        (= spriteType self.HORIZONTAL_SPRITE)
          (do
            (setv cellHeight (java_divide (bufferedImage.getHeight) totalAnimations))
            (setv cellWidth (java_divide (bufferedImage.getWidth) totalFrames))
            (setv columns totalFrames)
            (setv rows totalAnimations)
            (setv generatedBufferedImageArray (lfor _ (range rows) (* [None] columns)))
            (self.logUtil.putF (+ "Processing Individual Cells columns: " (str columns) " rows: " (str rows)) self self.commonStrings.RUN)
            (self.logUtil.putF (+ "Processing Individual Cells cellHeight: " (str cellHeight) " cellWidth: " (str cellWidth)) self self.commonStrings.RUN)
            (setv imageUtil (ImageUtil.getInstance))
            (setv nameEnding None)
            (setv x 0)
            (setv y 0)
            (for [index2 (range 0 rows)]
              (setv y (* cellHeight index2))
              (for [index3 (range 0 columns)]
                (setv x (* cellWidth index3))
                (setv (get (get generatedBufferedImageArray index2) index3) (bufferedImage.getSubimage (+ x widthReduction) (+ y heightReduction) (- cellWidth (* widthReduction 2)) (- cellHeight (* heightReduction 2))))
                (when (or (!= increaseWidth 0) (!= increaseHeight 0))
                  (setv (get (get generatedBufferedImageArray index2) index3) (imageUtil.createBufferedImageAllowTranslate (get (get generatedBufferedImageArray index2) index3) (+ cellWidth increaseWidth) (+ cellHeight increaseHeight) False True)))
                (setv nameEnding (str (. (StringMaker) (appendint index2) (append self.commonSeps.UNDERSCORE) (appendint index3))))
                (visitor.visit (get (get generatedBufferedImageArray index2) index3) nameEnding index)))
            (self.logUtil.putF "Processing Rows from Cells" self self.commonStrings.RUN)
            (setv imageUnifierProperties (ImageUnifierProperties))
            (imageUnifierProperties.setRows (str 1))
            (imageUnifierProperties.setColumns (str columns))
            (setv imageUnifierCell (ImageUnifierCell (str (- cellWidth (* 2 widthReduction))) (str (- cellHeight (* 2 heightReduction)))))
            (imageUnifierProperties.setImageUnifierCell imageUnifierCell)
            (for [index2 (range 0 rows)]
              (setv y (* cellHeight index2))
              (setv tempBufferedImageArray (* [None] columns))
              (for [index3 (range 0 columns)]
                (setv (get tempBufferedImageArray index3) (get (get generatedBufferedImageArray index2) index3))
                (setv nameEnding (str (. (StringMaker) (appendint index2) (append self.commonSeps.UNDERSCORE) (appendint 1) (append self._ROW)))))
              (setv generatedBufferedImage (. (ImageUnifierUtil.getInstance) (getImage tempBufferedImageArray imageUnifierProperties)))
              (visitor.visit generatedBufferedImage nameEnding index)))
        (= spriteType self.HORIZONTAL_ANIMATIONS)
          None
        (= spriteType self.DIRECTIONAL_ANIMATIONS)
          (do
            (setv totalFrames2 4)
            (setv cellHeight (java_divide (bufferedImage.getHeight) totalFrames2))
            (setv cellWidth (java_divide (bufferedImage.getWidth) totalAnimations))
            (setv columns totalAnimations)
            (setv rows totalFrames2)
            (setv generatedBufferedImageArray (lfor _ (range rows) (* [None] columns)))
            (self.logUtil.putF "Processing Individual Cells for each Direction" self self.commonStrings.RUN)
            (setv nameEnding None)
            (setv x 0)
            (setv y 0)
            (for [index2 (range 0 rows)]
              (setv y (* cellHeight index2))
              (for [index3 (range 0 columns)]
                (setv x (* cellWidth index3))
                (setv (get (get generatedBufferedImageArray index2) index3) (bufferedImage.getSubimage (+ x widthReduction) (+ y heightReduction) (- cellWidth (* widthReduction 2)) (- cellHeight (* heightReduction 2))))
                (when (or (!= increaseWidth 0) (!= increaseHeight 0))
                  (setv (get (get generatedBufferedImageArray index2) index3) (. (ImageUtil.getInstance) (createBufferedImageAllowTranslate (get (get generatedBufferedImageArray index2) index3) (+ cellWidth increaseWidth) (+ cellHeight increaseHeight) False True))))
                (setv nameEnding (str (. (StringMaker) (append (get self.commonStrings.DIRECTION_NAME index2)) (append self.commonSeps.UNDERSCORE) (appendint index3))))
                (visitor.visit (get (get generatedBufferedImageArray index2) index3) nameEnding index)))
            (setv imageUnifierProperties (ImageUnifierProperties))
            (imageUnifierProperties.setRows (str 1))
            (imageUnifierProperties.setColumns (str columns))
            (setv imageUnifierCell (ImageUnifierCell (+ (str (- cellWidth (* 2 widthReduction))) increaseWidth) (str (+ (- cellHeight (* 2 heightReduction)) increaseHeight))))
            (imageUnifierProperties.setImageUnifierCell imageUnifierCell)
            (self.logUtil.putF "Processing Rows from Cells for each Direction" self self.commonStrings.RUN)
            (for [index2 (range 0 rows)]
              (setv y (* cellHeight index2))
              (setv tempBufferedImageArray (* [None] columns))
              (for [index3 (range 0 columns)]
                (setv (get tempBufferedImageArray index3) (get (get generatedBufferedImageArray index2) index3))
                (setv nameEnding (str (. (StringMaker) (append (get self.commonStrings.DIRECTION_NAME index2)) (append self.commonSeps.UNDERSCORE) (appendint 1) (append self._ROW)))))
              (setv generatedBufferedImage (. (ImageUnifierUtil.getInstance) (getImage tempBufferedImageArray imageUnifierProperties)))
              (visitor.visit generatedBufferedImage nameEnding index)))))
    None))

; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _SpriteSplitterUtil_instance []
  (return (SpriteSplitterUtil)))

(lazy_static SpriteSplitterUtil "instance" _SpriteSplitterUtil_instance)

