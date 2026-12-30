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
; package org.allbinary.media.image.comparison.motion
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.media.image.io.ImageIOInterface [ImageIOInterface])
(defclass MotionRectanglesImageInputOutput [ImageIOInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.NUMBER_OF_IMAGES 1)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn save_j1 [self #^ int frame]
    (import org.allbinary.media.image.comparison.motion.AllMotionRectanglesResultsCacheSingleton [AllMotionRectanglesResultsCacheSingleton])
    (import org.allbinary.media.image.comparison.motion.ConsolidatedMotionRectanglesResultsCacheSingleton [ConsolidatedMotionRectanglesResultsCacheSingleton])
    (import org.allbinary.media.image.comparison.motion.ConstrainedMotionRectanglesResultsCacheSingleton [ConstrainedMotionRectanglesResultsCacheSingleton])
    (import org.allbinary.logic.util.cache.AutomaticCacheInterface [AutomaticCacheInterface])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (setv motionRectanglesResultsFrameCacheable (. (AllMotionRectanglesResultsCacheSingleton.getInstance) (get frame)))
    (if (is-not motionRectanglesResultsFrameCacheable None)
      (do
        (setv motionRectangles (motionRectanglesResultsFrameCacheable.getMotionRectangles))
        (self.save motionRectangles frame)
        (setv motionRectanglesResultsFrameCacheable (. (ConsolidatedMotionRectanglesResultsCacheSingleton.getInstance) (get frame)))
        (setv motionRectangles (motionRectanglesResultsFrameCacheable.getMotionRectangles))
        (self.save motionRectangles frame)
        (setv motionRectanglesResultsFrameCacheable (. (ConstrainedMotionRectanglesResultsCacheSingleton.getInstance) (get frame)))
        (setv motionRectangles (motionRectanglesResultsFrameCacheable.getMotionRectangles))
        (self.save motionRectangles frame))
      (self.logUtil.putF (+ "No Motion Rectangle Results for Frame: " (java_str frame)) self commonStrings.SAVE))
    None)
  (defn save_j2 [self #^ MotionRectangles motionRectangles #^ int frame]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.input.automation.ImageOutputData [ImageOutputData])
    (import org.allbinary.logic.java.number.LongUtil [LongUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.util.cache.PoolInterface [PoolInterface])
    (import org.allbinary.logic.visual.media.MediaDataFactory [MediaDataFactory])
    (import org.allbinary.media.image.ImagePersistanceUtil [ImagePersistanceUtil])
    (import org.allbinary.media.image.cache.BufferedImageCacheable [BufferedImageCacheable])
    (import org.allbinary.media.image.cache.BufferedImageInfo [BufferedImageInfo])
    (import org.allbinary.media.image.cache.BufferedImageInfoFactory [BufferedImageInfoFactory])
    (import org.allbinary.media.image.cache.BufferedImagePoolSingleton [BufferedImagePoolSingleton])
    (import org.allbinary.media.image.comparison.ImageComparisonResult [ImageComparisonResult])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (setv filePathStringBuffer (StringMaker))
    (filePathStringBuffer.append ImageOutputData.SAVE_PATH)
    (filePathStringBuffer.append (LongUtil.fillIn (str frame)))
    (filePathStringBuffer.append "_")
    (filePathStringBuffer.append (motionRectangles.getName))
    (setv filePathStringBuffer1 (StringMaker))
    (filePathStringBuffer1.append (str filePathStringBuffer))
    (filePathStringBuffer1.append "_1")
    (filePathStringBuffer1.append (. (MediaDataFactory.getInstance) JPG (getExtension)))
    (setv filePathStringBuffer2 (StringMaker))
    (filePathStringBuffer2.append (str filePathStringBuffer))
    (filePathStringBuffer2.append "_2")
    (filePathStringBuffer2.append (. (MediaDataFactory.getInstance) JPG (getExtension)))
    (setv filePathStringBuffer3 (StringMaker))
    (filePathStringBuffer3.append (str filePathStringBuffer))
    (filePathStringBuffer3.append (. (MediaDataFactory.getInstance) JPG (getExtension)))
    (self.logUtil.putF (+ "Motion Image File Path 1: " (if (is-not (setx _js (str filePathStringBuffer1)) None) _js "null")) self commonStrings.SAVE)
    (self.logUtil.putF (+ "Motion Image File Path 2: " (if (is-not (setx _js (str filePathStringBuffer2)) None) _js "null")) self commonStrings.SAVE)
    (self.logUtil.putF (+ "Motion Image File Path 2: " (if (is-not (setx _js (str filePathStringBuffer3)) None) _js "null")) self commonStrings.SAVE)
    (setv bufferedImageCacheables (* [None] self.NUMBER_OF_IMAGES))
    (setv imageComparisonInfo (motionRectangles.getImageComparisonResult))
    (setv originalBufferedImage (get (imageComparisonInfo.getBufferedImages) 0))
    (setv bufferedImageInfo (BufferedImageInfoFactory.getInstance imageComparisonInfo.imageWidth imageComparisonInfo.imageHeight (originalBufferedImage.getType)))
    (setv poolInterface (BufferedImagePoolSingleton.getInstance))
    (for [index (range 0 self.NUMBER_OF_IMAGES)]
      (setv (get bufferedImageCacheables index) (poolInterface.remove bufferedImageInfo)))
    (. (get bufferedImageCacheables 0) (getBufferedImage) (setData (. (get (imageComparisonInfo.getBufferedImages) 1) (getData))))
    (when (> self.NUMBER_OF_IMAGES 1)
      (. (get bufferedImageCacheables 1) (getBufferedImage) (setData (. (get (imageComparisonInfo.getBufferedImages) 1) (getData)))))
    (setv bufferedImageGraphicsArray None)
    (setv bufferedImageGraphicsArray (* [None] self.NUMBER_OF_IMAGES))
    (for [index (range 0 self.NUMBER_OF_IMAGES)]
      (setv (get bufferedImageGraphicsArray index) (. (get bufferedImageCacheables index) (getBufferedImage) (getGraphics))))
    (setv rectangelList (motionRectangles.getVector))
    (setv size (rectangelList.size))
    (for [index2 (range 0 size)]
      (setv motionRectangle (rectangelList.get index2))
      (setv rectangle (motionRectangle.getRectangle))
      (for [index (range 0 self.NUMBER_OF_IMAGES)]
        (. (get bufferedImageGraphicsArray index) (setColor Color.ORANGE))
        (. (get bufferedImageGraphicsArray index) (drawRect rectangle.x rectangle.y rectangle.width rectangle.height))))
    (setv imagePersistanceUtil (ImagePersistanceUtil.getInstance))
    (when (> self.NUMBER_OF_IMAGES 1)
      ((if (= (. (type imagePersistanceUtil) __name__) "ImagePersistanceUtil") (getattr imagePersistanceUtil "saveWithImageIO_j2_1" imagePersistanceUtil.saveWithImageIO) imagePersistanceUtil.saveWithImageIO) (str filePathStringBuffer1) (. (get bufferedImageCacheables 1) (getBufferedImage))))
    ((if (= (. (type imagePersistanceUtil) __name__) "ImagePersistanceUtil") (getattr imagePersistanceUtil "saveWithImageIO_j2_1" imagePersistanceUtil.saveWithImageIO) imagePersistanceUtil.saveWithImageIO) (str filePathStringBuffer2) (. (get bufferedImageCacheables 0) (getBufferedImage)))
    (when (> self.NUMBER_OF_IMAGES 2)
      ((if (= (. (type imagePersistanceUtil) __name__) "ImagePersistanceUtil") (getattr imagePersistanceUtil "saveWithImageIO_j2_1" imagePersistanceUtil.saveWithImageIO) imagePersistanceUtil.saveWithImageIO) (str filePathStringBuffer3) (. (get bufferedImageCacheables 2) (getBufferedImage))))
    None)
  (defn save [self #* args]
    (setv implementation (__class__.__dict__.get (+ "save_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (save #* args)))))

; from java.awt.Graphics import Graphics
; from java.awt.Rectangle import Rectangle
; from java.awt.Color import Color
; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.input.automation.ImageOutputData import ImageOutputData
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.java.number.LongUtil import LongUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.util.cache.AutomaticCacheInterface import AutomaticCacheInterface
; from org.allbinary.logic.util.cache.PoolInterface import PoolInterface
; from org.allbinary.logic.visual.media.MediaDataFactory import MediaDataFactory
; from org.allbinary.media.image.ImagePersistanceUtil import ImagePersistanceUtil
; from org.allbinary.media.image.cache.BufferedImageCacheable import BufferedImageCacheable
; from org.allbinary.media.image.cache.BufferedImageInfo import BufferedImageInfo
; from org.allbinary.media.image.cache.BufferedImageInfoFactory import BufferedImageInfoFactory
; from org.allbinary.media.image.cache.BufferedImagePoolSingleton import BufferedImagePoolSingleton
; from org.allbinary.media.image.comparison.ImageComparisonResult import ImageComparisonResult
; from org.allbinary.string.CommonStrings import CommonStrings

