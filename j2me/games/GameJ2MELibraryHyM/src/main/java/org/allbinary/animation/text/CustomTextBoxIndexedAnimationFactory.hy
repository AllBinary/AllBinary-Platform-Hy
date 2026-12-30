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
; package org.allbinary.animation.text
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
(defclass CustomTextBoxIndexedAnimationFactory [AnimationInterfaceFactoryInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "scaleProperties" (vars self))
      (setv self.scaleProperties None))
    (when (not-in "maxLength" (vars self))
      (setv self.maxLength 0))
    None)
  (defn __init__ [self #^ int fontSize #^ int maxLength]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    (__class__._init_fields self)
    (setv self.scaleProperties (ScaleProperties))
    (setv self.scaleProperties.scaleHeight fontSize)
    (setv self.maxLength maxLength)
    None)
  (defn getInstance [self #^ int instanceId]
    (import org.allbinary.animation.text.CustomTextBox2 [CustomTextBox2])
    (import org.allbinary.animation.text.CustomTextBoxIndexedAnimation [CustomTextBoxIndexedAnimation])
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.TextField [TextField])
    (import org.allbinary.graphics.form.item.CustomTextBox [CustomTextBox])
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.game.canvas.ABToGBUtil [ABToGBUtil])
    (import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas [AllBinaryGameCanvas])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv abToGBUtil (ABToGBUtil.getInstance))
    (setv abCanvas abToGBUtil.abCanvas)
    (setv font (Font.getFont Font.FACE_SYSTEM Font.STYLE_PLAIN self.scaleProperties.scaleHeight))
    (setv customTextBox (CustomTextBox2 (abCanvas.getCustomCommandListener) (. (StringUtil.getInstance) EMPTY_STRING) (. (StringUtil.getInstance) EMPTY_STRING) self.maxLength TextField.ANY font (. (abCanvas.getLayerManager) (getBackgroundBasicColor)) (. (abCanvas.getLayerManager) (getForegroundBasicColor))))
    (return (CustomTextBoxIndexedAnimation customTextBox)))
  (defn setInitialScale [self #^ ScaleProperties scaleProperties]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    (setv fontSize self.scaleProperties.scaleHeight)
    (setv self.scaleProperties scaleProperties)
    (when (< self.scaleProperties.scaleHeight 6)
      (setv self.scaleProperties.scaleHeight fontSize))
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.TextField import TextField
; from org.allbinary.graphics.form.item.CustomTextBox import CustomTextBox
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
; from org.allbinary.game.displayable.canvas.AllBinaryGameCanvas import AllBinaryGameCanvas
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.media.ScaleProperties import ScaleProperties

