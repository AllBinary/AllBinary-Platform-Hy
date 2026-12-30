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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageArrayRotationUtil []
  (setv #^ ImageArrayRotationUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.TOTAL_ANGLE "totalAngle: ")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ImageArrayRotationUtil.instance))
  (defn process [self #^ ImageProcessorInput imageProcessorInput #^ str input #^ ImageProcessedVisitor visitor]
    (import org.allbinary.media.image.ImageJ2SERotationUtil [ImageJ2SERotationUtil])
    (setv totalAngle None)
    (cond
      (= input self.commonStrings.UP)
        (setv totalAngle (- 90))
      (= input self.commonStrings.DOWN)
        (setv totalAngle 90)
      True
        (setv totalAngle (int input)))
    (setv generatedBufferedImage None)
    (setv bufferedImageArray (imageProcessorInput.getBufferedImageArray))
    (for [index (range 0 (len bufferedImageArray))]
      (self.logUtil.putF (+ (if (is-not self.TOTAL_ANGLE None) self.TOTAL_ANGLE "null") (java_str totalAngle)) self self.commonStrings.RUN)
      (setv generatedBufferedImage (. (ImageJ2SERotationUtil.getInstance) (getRotatedImage (get bufferedImageArray index) (int totalAngle))))
      (visitor.visit generatedBufferedImage input index))
    None))

; from java.awt.image.BufferedImage import BufferedImage
; from java.io.IOException import IOException
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _ImageArrayRotationUtil_instance []
  (return (ImageArrayRotationUtil)))

(lazy_static ImageArrayRotationUtil "instance" _ImageArrayRotationUtil_instance)

