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
; package org.allbinary.input.media.image.capture
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.media.image.io.ImageIOInterface [ImageIOInterface])
(defclass CapturedImageInputOutput [ImageIOInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn save_j1 [self #^ int frame]
    (import org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton [CapturedBufferedImagesCacheSingleton])
    (import org.allbinary.logic.util.cache.AutomaticCacheInterface [AutomaticCacheInterface])
    (import org.allbinary.media.image.cache.BufferedImageFrameCacheable [BufferedImageFrameCacheable])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (setv capturedBufferedImageCacheable (. (CapturedBufferedImagesCacheSingleton.getInstance) (get frame)))
    (self.logUtil.putF (+ "Saving: " (if (is-not (setx _js (str capturedBufferedImageCacheable)) None) _js "null")) self commonStrings.SAVE)
    (self.save (capturedBufferedImageCacheable.getBufferedImage) frame)
    None)
  (defn save_j2 [self #^ BufferedImage bufferedImage #^ int frame]
    (import org.allbinary.input.automation.ImageOutputData [ImageOutputData])
    (import org.allbinary.logic.java.number.LongUtil [LongUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.visual.media.MediaDataFactory [MediaDataFactory])
    (import org.allbinary.media.image.ImagePersistanceUtil [ImagePersistanceUtil])
    (import org.allbinary.media.image.ImageUtil [ImageUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (setv imageUtil (ImageUtil.getInstance))
    (setv filePathStringBuffer (StringMaker))
    (filePathStringBuffer.append ImageOutputData.SAVE_PATH)
    (filePathStringBuffer.append (LongUtil.fillIn (str frame)))
    (filePathStringBuffer.append (. (MediaDataFactory.getInstance) JPG (getExtension)))
    (setv filePath (str filePathStringBuffer))
    (self.logUtil.putF (+ "Image File Path: " (if (is-not filePath None) filePath "null") (if (is-not (setx _js (imageUtil.toString bufferedImage)) None) _js "null")) self commonStrings.SAVE)
    (setv imagePersistanceUtil (ImagePersistanceUtil.getInstance))
    ((if (= (. (type imagePersistanceUtil) __name__) "ImagePersistanceUtil") (getattr imagePersistanceUtil "saveWithImageIO_j2_1" imagePersistanceUtil.saveWithImageIO) imagePersistanceUtil.saveWithImageIO) filePath bufferedImage)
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
; from org.allbinary.media.image.ImageUtil import ImageUtil
; from org.allbinary.media.image.cache.BufferedImageFrameCacheable import BufferedImageFrameCacheable
; from org.allbinary.string.CommonStrings import CommonStrings

