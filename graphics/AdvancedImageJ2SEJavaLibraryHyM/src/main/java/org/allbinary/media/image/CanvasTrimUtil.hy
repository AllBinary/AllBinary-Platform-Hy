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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CanvasTrimUtil []
  (setv #^ CanvasTrimUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.stringUtil (StringUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return CanvasTrimUtil.instance))
  (defn process [self #^ ImageProcessorInput imageProcessorInput #^ int cutCanvasFromLeftReduction #^ int cutCanvasFromTopReduction #^ int cutCanvasFromRightReduction #^ int cutCanvasFromBottomReduction #^ ImageProcessedVisitor visitor]
    (setv bufferedImageArray (imageProcessorInput.getBufferedImageArray))
    (setv subBufferedImageArray (* [None] (len bufferedImageArray)))
    (setv size (len bufferedImageArray))
    (setv bufferedImage None)
    (for [index (range 0 size)]
      (setv bufferedImage (get bufferedImageArray index))
      (setv (get subBufferedImageArray index) (bufferedImage.getSubimage cutCanvasFromLeftReduction cutCanvasFromTopReduction (- (bufferedImage.getWidth) cutCanvasFromLeftReduction cutCanvasFromRightReduction) (- (bufferedImage.getHeight) cutCanvasFromTopReduction cutCanvasFromBottomReduction)))
      (visitor.visit (get subBufferedImageArray index) self.stringUtil.EMPTY_STRING index))
    None))

; from java.awt.image.BufferedImage import BufferedImage
; from java.io.IOException import IOException
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _CanvasTrimUtil_instance []
  (return (CanvasTrimUtil)))

(lazy_static CanvasTrimUtil "instance" _CanvasTrimUtil_instance)

