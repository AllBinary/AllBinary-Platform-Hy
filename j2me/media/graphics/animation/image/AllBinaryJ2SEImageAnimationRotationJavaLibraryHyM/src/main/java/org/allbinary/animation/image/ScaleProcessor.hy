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
; package org.allbinary.animation.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.animation.image.ScaleBaseProcessor [ScaleBaseProcessor])
(defclass [java_inherited_overloads] ScaleProcessor [ScaleBaseProcessor]
  (setv #^ ScaleProcessor instanceC None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "imageScaleUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.media.image.ImageScaleUtil [ImageScaleUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.imageScaleUtil (ImageScaleUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ScaleProcessor.instanceC))
  (defn update [self #^ Image originalImage #^ (get list Image) originalImageArray #^ (get list Image) ximageToShowArray #^ int unused #^ float scaleX #^ float scaleY #^ float maxScaleX #^ float maxScaleY]
    (import javax.microedition.lcdui.Image [Image])
    (try
      (self.imageScaleUtil.scale2 originalImage originalImageArray ximageToShowArray unused scaleX scaleY maxScaleX maxScaleY)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.UPDATE e)))
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.media.image.ImageScaleUtil import ImageScaleUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _ScaleProcessor_instanceC []
  (return (ScaleProcessor)))

(lazy_static ScaleProcessor "instanceC" _ScaleProcessor_instanceC)

