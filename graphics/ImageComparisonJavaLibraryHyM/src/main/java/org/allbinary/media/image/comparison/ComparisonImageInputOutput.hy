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
; package org.allbinary.media.image.comparison
(import __future__ [annotations])
(import org.allbinary.media.image.io.ImageIOInterface [ImageIOInterface])
(defclass ComparisonImageInputOutput [ImageIOInterface]
  (setv #^ str ROOT_NAME "_Changed_")
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn save_j1 [self frame]
    (import org.allbinary.media.image.comparison.ImageComparisonResultCacheSingleton [ImageComparisonResultCacheSingleton])
    (import org.allbinary.logic.util.cache.AutomaticCacheInterface [AutomaticCacheInterface])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (if (> frame 0)
      (do
        (setv imageComparisonResultFrameCacheable (. (ImageComparisonResultCacheSingleton.getInstance) (get frame)))
        (if (is-not imageComparisonResultFrameCacheable None)
          (do
            (setv imageComparisonResult (imageComparisonResultFrameCacheable.getImageComparisonResult))
            (self.save imageComparisonResult (imageComparisonResultFrameCacheable.getFrame)))
          (self.logUtil.putF (+ "Comparison Results Not Available for Output: " (str frame)) self commonStrings.SAVE)))
      (self.logUtil.putF (+ "No Comparison Results: for first frame: " (str frame)) self commonStrings.SAVE))
    None)
  (defn save_j2 [self imageComparisonResult frame]
    (import org.allbinary.media.image.comparison.ChangedPixelsUtil [ChangedPixelsUtil])
    (import org.allbinary.input.automation.ImageOutputData [ImageOutputData])
    (import org.allbinary.logic.java.number.LongUtil [LongUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.visual.media.MediaDataFactory [MediaDataFactory])
    (import org.allbinary.media.image.ImagePersistanceUtil [ImagePersistanceUtil])
    (import org.allbinary.media.image.cache.BufferedImageCacheable [BufferedImageCacheable])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (setv filePathStringBuffer (StringMaker))
    (filePathStringBuffer.append ImageOutputData.SAVE_PATH)
    (filePathStringBuffer.append (LongUtil.fillIn (str frame)))
    (filePathStringBuffer.append ComparisonImageInputOutput.ROOT_NAME)
    (setv filePathStringBuffer1 (StringMaker))
    (filePathStringBuffer1.append (str filePathStringBuffer))
    (filePathStringBuffer1.append "_1")
    (filePathStringBuffer1.append (. (MediaDataFactory.getInstance) JPG (getExtension)))
    (setv filePath1 (str filePathStringBuffer1))
    (setv filePathStringBuffer2 (StringMaker))
    (filePathStringBuffer2.append (str filePathStringBuffer))
    (filePathStringBuffer2.append "_2")
    (filePathStringBuffer2.append (. (MediaDataFactory.getInstance) JPG (getExtension)))
    (setv filePath2 (str filePathStringBuffer2))
    (setv bufferedImageCacheables (ChangedPixelsUtil.generateBufferedImageChacheables imageComparisonResult))
    (self.logUtil.putF (+ "Comparison Image File Path 1: " filePath1) self commonStrings.SAVE)
    (self.logUtil.putF (+ "Comparison Image File Path 2: " filePath2) self commonStrings.SAVE)
    (setv bufferedImageArray (* [None] 2))
    (setv (get bufferedImageArray 0) (. (get bufferedImageCacheables 0) (getBufferedImage)))
    (setv (get bufferedImageArray 1) (. (get bufferedImageCacheables 1) (getBufferedImage)))
    (setv imagePersistanceUtil (ImagePersistanceUtil.getInstance))
    (imagePersistanceUtil.saveWithImageIO filePath1 (get bufferedImageArray 0))
    (imagePersistanceUtil.saveWithImageIO filePath2 (get bufferedImageArray 1))
    None)
  (defn save [self #* args]
    (setv implementation (__class__.__dict__.get (+ "save_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (save #* args)))))

; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.input.automation.ImageOutputData import ImageOutputData
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.java.number.LongUtil import LongUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.util.cache.AutomaticCacheInterface import AutomaticCacheInterface
; from org.allbinary.logic.visual.media.MediaDataFactory import MediaDataFactory
; from org.allbinary.media.image.ImagePersistanceUtil import ImagePersistanceUtil
; from org.allbinary.media.image.cache.BufferedImageCacheable import BufferedImageCacheable
; from org.allbinary.string.CommonStrings import CommonStrings

