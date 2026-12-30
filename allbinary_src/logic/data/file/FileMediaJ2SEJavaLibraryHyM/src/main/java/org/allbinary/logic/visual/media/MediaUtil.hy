; Generated Code Do Not Modify
; package org.allbinary.logic.visual.media
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
;import com.sun.imageio.plugins.common.ImageUtil;
(defclass MediaUtil []
  (setv #^ MediaUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return MediaUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn saveImageFile [self #^ AbFile originalImageFile #^ str newImageFileName #^ str category #^ MediaData mediaData #^ int newWidth #^ int newHeight]
    (import org.allbinary.logic.visual.media.ImageIOUtil [ImageIOUtil])
    (import org.allbinary.logic.visual.media.ImageIOUtil [ImageIOUtil])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.media.image.ImageUtil [ImageUtil])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (when (or (is originalImageFile None) (not (java_predicate originalImageFile "isFile")))
      (raise (Exception "Original Image File Does Not Exist.")))
    (setv bufferedImage (ImageIOUtil.read originalImageFile))
    (when (is bufferedImage None)
      (raise (Exception "Unable to find ImageReader for this file.")))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (setv hashMap (self.getImageBufferPropertyHashMap bufferedImage))
      (self.logUtil.putF (+ "Image Properties: " (if (is-not (setx _js (str hashMap)) None) _js "null")) self "saveImageFile()"))
    (setv imageFile (AbFile.createAbFile (+ (if (is-not category None) category "null") (if (is-not newImageFileName None) newImageFileName "null"))))
    (imageFile.createNewFile)
    (setv imageUtil (ImageUtil.getInstance))
    (setv newBufferedImage (imageUtil.createBufferedImageForSave bufferedImage newWidth newHeight))
    (setv isWritten (ImageIOUtil.write newBufferedImage (mediaData.getName) imageFile))
    (when (not isWritten)
      (raise (Exception "Unable to write.")))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (setv commonLabels (CommonLabels.getInstance))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "Get Path: ")
      (stringBuffer.append (originalImageFile.getPath))
      (stringBuffer.append "\nNewImageFileName: ")
      (stringBuffer.append newImageFileName)
      (stringBuffer.append "\nCategory: ")
      (stringBuffer.append category)
      (stringBuffer.append "\nSave File Type: ")
      (stringBuffer.append (mediaData.getName))
      (. (stringBuffer.append "\nNew") (append commonLabels.WIDTH_LABEL))
      (stringBuffer.appendint newWidth)
      (. (stringBuffer.append "\nNew") (append commonLabels.HEIGHT_LABEL))
      (stringBuffer.appendint newHeight)
      (stringBuffer.append "\nFile Length: ")
      (stringBuffer.appendlong (originalImageFile.length))
      (stringBuffer.append "\nNew File Length: ")
      (stringBuffer.appendlong (imageFile.length))
      (self.logUtil.putF (str stringBuffer) self "saveImageFile()"))
    None)
  (defn [staticmethod] getImageBufferPropertyHashMap [#^ BufferedImage bufferedImage]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (setv propertyStringArray (bufferedImage.getPropertyNames))
    (when (is-not propertyStringArray None)
      (for [index (range 0 (len propertyStringArray))]
        (setv propertyObject (bufferedImage.getProperty (get propertyStringArray index)))
        (hashMap.put (get propertyStringArray index) (str propertyObject))))
    (return hashMap)))

; from java.awt.image.BufferedImage import BufferedImage
; from java.awt.image.RenderedImage import RenderedImage
; from java.util.HashMap import HashMap
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.media.image.ImageUtil import ImageUtil
; from org.allbinary.string.CommonLabels import CommonLabels
(defn _MediaUtil_instance []
  (return (MediaUtil)))

(lazy_static MediaUtil "instance" _MediaUtil_instance)

