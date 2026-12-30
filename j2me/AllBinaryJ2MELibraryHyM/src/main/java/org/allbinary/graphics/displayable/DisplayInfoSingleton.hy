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
; package org.allbinary.graphics.displayable
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass DisplayInfoSingleton []
  (setv #^ DisplayInfoSingleton SINGLETON None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.displayable.event.DisplayChangeEvent [DisplayChangeEvent])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonLabels (CommonLabels.getInstance))
    (setv self.commonSeps (CommonSeps.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.ORIENTATION "ORIENTATION")
    (setv self.ADJUSTING_FOR_SCALING_IN_PORTRAIT "Adjusting for Scaling in portrait display ratio: ")
    (setv self.ADJUSTING_FOR_SCALING_IN_LANDSCAPE "Adjusting for Scaling in landscape display ratio: ")
    (setv self.last (* [0] 4))
    (setv self.lastHalf (* [0] 4))
    (setv self.full (* [0] 4))
    (when (not-in "top" (vars self))
      (setv self.top 0))
    (when (not-in "left" (vars self))
      (setv self.left 0))
    (when (not-in "xOffset" (vars self))
      (setv self.xOffset 0))
    (when (not-in "yOffset" (vars self))
      (setv self.yOffset 0))
    (when (not-in "scaleLargestTo" (vars self))
      (setv self.scaleLargestTo 0.0))
    (setv self.WIDTH 0)
    (setv self.HEIGHT 1)
    (setv self.CUSTOM_WIDTH 2)
    (setv self.CUSTOM_HEIGHT 3)
    (setv self.scalableListener (BaseScalable))
    (when (not-in "displayRatio" (vars self))
      (setv self.displayRatio 0.0))
    (setv self.ratio 1.0)
    (setv self.SET_LAST_SIZE_METHOD_NAME "setLastSize")
    (setv self.FULL_WIDTH " FullWidth: ")
    (setv self.FULL_HEIGHT " FullHeight: ")
    (setv self.LAST_WIDTH "LastWidth: ")
    (setv self.LAST_HEIGHT " LastHeight: ")
    (setv self.PORTRAIT "Portrait")
    (setv self.LANDSCAPE "Landscape")
    (setv self.displayChangeEvent (DisplayChangeEvent self))
    (setv self.FIRE_METHOD_NAME "fire")
    (setv self.REASON "reason: ")
    (setv self.UPDATE_FROM_ORIENTATION_CHANGE "Updating from Orientation Change ")
    (setv self.list_ (BasicArrayListD))
    (setv self.DISPLAY_INFO "Display Info: ")
    (setv self.FULL "full")
    (setv self.LAST "last")
    (setv self.LAST_HALF "lastHalf")
    None)
  (defn [staticmethod] getInstance []
    (return DisplayInfoSingleton.SINGLETON))
  (defn __init__ [self]
    (import org.allbinary.AndroidUtil [AndroidUtil])
    (__class__._init_fields self)
    (setv size (len self.last))
    (for [index (range 0 size)]
      (setv (get self.last index) 0)
      (setv (get self.lastHalf index) 0)
      (setv (get self.full index) 0))
    (if (java_predicate AndroidUtil "isAndroid")
      (setv self.scaleLargestTo 640.0)
      (setv self.scaleLargestTo 1080.0))
    None)
  (defn getLastHalf [self]
    (return self.lastHalf))
  (defn getLast [self]
    (return self.last))
  (defn getFull [self]
    (return self.full))
  (defn getScaleLargestTo [self]
    (return self.scaleLargestTo))
  (defn setScaleLargestTo [self #^ int scaleLargestTo]
    (setv self.scaleLargestTo (float scaleLargestTo))
    None)
  (defn setLastSize [self #^ int aLastWidth #^ int aLastHeight #^ str reason]
    (when (or (!= (get self.full self.WIDTH) aLastWidth) (!= (get self.full self.HEIGHT) aLastHeight))
      (self.setLastSizeForce aLastWidth aLastHeight reason))
    None)
  (defn setLastSizeForce [self #^ int aLastWidth #^ int aLastHeight #^ str reason]
    (import org.allbinary.graphics.threed.SWTJOGLProcessor [SWTJOGLProcessor])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.os.GenericOperatingSystem [GenericOperatingSystem])
    (import org.allbinary.logic.system.os.OperatingSystemFactory [OperatingSystemFactory])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (setv stringMaker (StringMaker))
    (self.logUtil.putF (str (. (stringMaker.append (. (CommonLabels.getInstance) START_LABEL)) (append reason))) self self.SET_LAST_SIZE_METHOD_NAME)
    (setv aFullWidth aLastWidth)
    (setv aFullHeight aLastHeight)
    (stringMaker.delete 0 (stringMaker.length))
    (self.logUtil.putF (str (. (stringMaker.append self.FULL_WIDTH) (appendint aFullWidth) (append self.FULL_HEIGHT) (appendint aFullHeight) (append (str self)))) self self.SET_LAST_SIZE_METHOD_NAME)
    (setv operatingSystemInterface (. (OperatingSystemFactory.getInstance) (getOperatingSystemInstance)))
    (when (java_predicate operatingSystemInterface "isOverScan")
      (setv aLastWidth (java_divide (* aLastWidth (operatingSystemInterface.getOverScanXPercent)) 100))
      (setv aLastHeight (java_divide (* aLastHeight (operatingSystemInterface.getOverScanYPercent)) 100)))
    (when (java_predicate operatingSystemInterface "isScalable")
      (if (self.isPortraitWH aLastWidth aLastHeight)
        (if (> (float aLastHeight) self.scaleLargestTo)
          (do
            (setv self.displayRatio (if (float aLastHeight) (/ self.scaleLargestTo (float aLastHeight)) (java_fdiv self.scaleLargestTo (float aLastHeight))))
            (setv self.ratio (if self.scaleLargestTo (/ (float aLastHeight) self.scaleLargestTo) (java_fdiv (float aLastHeight) self.scaleLargestTo)))
            (stringMaker.delete 0 (stringMaker.length))
            (self.logUtil.putF (str (. (stringMaker.append self.ADJUSTING_FOR_SCALING_IN_PORTRAIT) (appendfloat self.displayRatio))) self self.SET_LAST_SIZE_METHOD_NAME)
            (setv aLastWidth (java_d2i (* (float aLastWidth) self.displayRatio)))
            (setv aLastHeight (java_d2i (* (float aLastHeight) self.displayRatio)))
            (self.scalableListener.scale self.ratio))
          (do
            (setv self.ratio 1.0)
            (self.scalableListener.scale self.ratio)))
        (if (> (float aLastWidth) self.scaleLargestTo)
          (do
            (setv self.displayRatio (if (float aLastWidth) (/ self.scaleLargestTo (float aLastWidth)) (java_fdiv self.scaleLargestTo (float aLastWidth))))
            (setv self.ratio (if self.scaleLargestTo (/ (float aLastWidth) self.scaleLargestTo) (java_fdiv (float aLastWidth) self.scaleLargestTo)))
            (stringMaker.delete 0 (stringMaker.length))
            (self.logUtil.putF (str (. (stringMaker.append self.ADJUSTING_FOR_SCALING_IN_LANDSCAPE) (appendfloat self.displayRatio))) self self.SET_LAST_SIZE_METHOD_NAME)
            (setv aLastWidth (java_d2i (* (float aLastWidth) self.displayRatio)))
            (setv aLastHeight (java_d2i (* (float aLastHeight) self.displayRatio)))
            (self.scalableListener.scale self.ratio))
          (do
            (setv self.ratio 1.0)
            (self.scalableListener.scale self.ratio)))))
    (stringMaker.delete 0 (stringMaker.length))
    (self.logUtil.putF (str (. (stringMaker.append self.LAST_WIDTH) (appendint aLastWidth) (append self.LAST_HEIGHT) (appendint aLastHeight))) self self.SET_LAST_SIZE_METHOD_NAME)
    (setv self.xOffset (if (and (<= (setx _jw (- aFullWidth aLastWidth)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.yOffset (if (and (<= (setx _jw (- aFullHeight aLastHeight)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.left (self.scalableListener.getLeft self.xOffset))
    (setv self.top (self.scalableListener.getTop self.yOffset))
    (setv (get self.full self.WIDTH) aFullWidth)
    (setv (get self.full self.HEIGHT) aFullHeight)
    (setv (get self.last self.WIDTH) aLastWidth)
    (setv (get self.lastHalf self.WIDTH) (>> (int (get self.last self.WIDTH)) (& (int 1) 31)))
    (setv (get self.last self.HEIGHT) aLastHeight)
    (setv (get self.lastHalf self.HEIGHT) (>> (int (get self.last self.HEIGHT)) (& (int 1) 31)))
    (. (SWTJOGLProcessor.getInstance) (setCustom aLastWidth aLastHeight self.ratio))
    (self.add self.SET_LAST_SIZE_METHOD_NAME)
    None)
  (defn isPortraitWH [self #^ int lastWidth #^ int lastHeight]
    (if (> lastHeight lastWidth)
      (return True)
      (return False))
    None)
  (defn isPortrait [self]
    (return (self.isPortraitWH (get self.last self.WIDTH) (get self.last self.HEIGHT))))
  (defn add [self #^ str reason]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringMaker (StringMaker))
    (self.logUtil.putF (str (. (stringMaker.append self.REASON) (append reason))) self self.FIRE_METHOD_NAME)
    (stringMaker.delete 0 (stringMaker.length))
    (self.logUtil.putF (self.toStringAppend stringMaker) self self.FIRE_METHOD_NAME)
    (self.list_.add reason)
    None)
  (defn process [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (try
      (when (> (self.list_.size) 0)
        (self.processForced))
      (self.list_.clear)
      (except [e Exception]
        (PreLogUtil.putOE self.commonStrings.EXCEPTION self self.FIRE_METHOD_NAME e)))
    None)
  (defn processForced [self]
    (import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler [DisplayChangeEventHandler])
    (import org.allbinary.graphics.displayable.event.LastDisplayChangeEventHandler [LastDisplayChangeEventHandler])
    (import org.allbinary.graphics.threed.SWTJOGLProcessor [SWTJOGLProcessor])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (try
      (setv swtJOGLProcessor (SWTJOGLProcessor.getInstance))
      (swtJOGLProcessor.clear)
      (. (DisplayChangeEventHandler.getInstance) (fireEvent self.displayChangeEvent))
      (. (LastDisplayChangeEventHandler.getInstance) (fireEvent self.displayChangeEvent))
      (swtJOGLProcessor.onSurfaceChanged)
      (except [e Exception]
        (PreLogUtil.putOE self.commonStrings.EXCEPTION self self.FIRE_METHOD_NAME e)))
    None)
  (defn update [self #^ Displayable displayable #^ str reason]
    (import javax.microedition.lcdui.Displayable [Displayable])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.graphics.threed.SWTJOGLProcessor [SWTJOGLProcessor])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.os.GenericOperatingSystem [GenericOperatingSystem])
    (import org.allbinary.logic.system.os.OperatingSystemFactory [OperatingSystemFactory])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (setv aLastWidth (displayable.getWidth))
    (setv aLastHeight (displayable.getHeight))
    (setv aFullWidth aLastWidth)
    (setv aFullHeight aLastHeight)
    (setv stringMaker (StringMaker))
    (self.logUtil.putF (str (. (stringMaker.append (. (CommonLabels.getInstance) START_LABEL)) (append reason) (append self.LAST_WIDTH) (appendint aLastWidth) (append self.LAST_HEIGHT) (appendint aLastHeight) (append self.commonSeps.SPACE) (append (str self)))) self self.commonStrings.UPDATE)
    (when (and (> aLastWidth 0) (> aLastHeight 0))
      (setv features (Features.getInstance))
      (setv openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
      (when (or (not (features.isDefault openGLFeatureFactory.OPENGL)) (!= (get self.last self.WIDTH) aLastWidth) (!= (get self.last self.HEIGHT) aLastHeight))
        (stringMaker.delete 0 (stringMaker.length))
        (self.logUtil.putF (str (stringMaker.append self.UPDATE_FROM_ORIENTATION_CHANGE)) self self.commonStrings.UPDATE)
        (setv operatingSystemInterface (. (OperatingSystemFactory.getInstance) (getOperatingSystemInstance)))
        (when (java_predicate operatingSystemInterface "isOverScan")
          (setv aLastWidth (java_divide (* aLastWidth (operatingSystemInterface.getOverScanXPercent)) 100))
          (setv aLastHeight (java_divide (* aLastHeight (operatingSystemInterface.getOverScanYPercent)) 100)))
        (when (java_predicate operatingSystemInterface "isScalable")
          (if (self.isPortraitWH aLastWidth aLastHeight)
            (if (> (float aLastHeight) self.scaleLargestTo)
              (do
                (setv self.displayRatio (if (float aLastHeight) (/ self.scaleLargestTo (float aLastHeight)) (java_fdiv self.scaleLargestTo (float aLastHeight))))
                (setv self.ratio (if self.scaleLargestTo (/ (float aLastHeight) self.scaleLargestTo) (java_fdiv (float aLastHeight) self.scaleLargestTo)))
                (stringMaker.delete 0 (stringMaker.length))
                (self.logUtil.putF (str (. (stringMaker.append self.ADJUSTING_FOR_SCALING_IN_PORTRAIT) (appendfloat self.displayRatio))) self self.commonStrings.UPDATE)
                (setv aLastWidth (java_d2i (* (float aLastWidth) self.displayRatio)))
                (setv aLastHeight (java_d2i (* (float aLastHeight) self.displayRatio)))
                (self.scalableListener.scale self.ratio))
              (do
                (setv self.ratio 1.0)
                (self.scalableListener.scale self.ratio)))
            (if (> (float aLastWidth) self.scaleLargestTo)
              (do
                (setv self.displayRatio (if (float aLastWidth) (/ self.scaleLargestTo (float aLastWidth)) (java_fdiv self.scaleLargestTo (float aLastWidth))))
                (setv self.ratio (if self.scaleLargestTo (/ (float aLastWidth) self.scaleLargestTo) (java_fdiv (float aLastWidth) self.scaleLargestTo)))
                (stringMaker.delete 0 (stringMaker.length))
                (self.logUtil.putF (str (. (stringMaker.append self.ADJUSTING_FOR_SCALING_IN_LANDSCAPE) (appendfloat self.displayRatio))) self self.commonStrings.UPDATE)
                (setv aLastWidth (java_d2i (* (float aLastWidth) self.displayRatio)))
                (setv aLastHeight (java_d2i (* (float aLastHeight) self.displayRatio)))
                (self.scalableListener.scale self.ratio))
              (do
                (setv self.ratio 1.0)
                (self.scalableListener.scale self.ratio)))))
        (stringMaker.delete 0 (stringMaker.length))
        (self.logUtil.putF (str (. (stringMaker.append self.UPDATE_FROM_ORIENTATION_CHANGE) (append self.LAST_WIDTH) (appendint aLastWidth) (append self.LAST_HEIGHT) (appendint aLastHeight))) self self.commonStrings.UPDATE)
        (setv self.xOffset (if (and (<= (setx _jw (- aFullWidth aLastWidth)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (setv self.yOffset (if (and (<= (setx _jw (- aFullHeight aLastHeight)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (setv self.left (self.scalableListener.getLeft self.xOffset))
        (setv self.top (self.scalableListener.getTop self.yOffset))
        (setv (get self.full self.WIDTH) aFullWidth)
        (setv (get self.full self.HEIGHT) aFullHeight)
        (setv (get self.last self.WIDTH) aLastWidth)
        (setv (get self.lastHalf self.WIDTH) (>> (int (get self.last self.WIDTH)) (& (int 1) 31)))
        (setv (get self.last self.HEIGHT) aLastHeight)
        (setv (get self.lastHalf self.HEIGHT) (>> (int (get self.last self.HEIGHT)) (& (int 1) 31)))
        (. (SWTJOGLProcessor.getInstance) (setCustom aLastWidth aLastHeight self.ratio))
        (self.add self.commonStrings.UPDATE)))
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (return (self.toStringAppend stringBuffer)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn toStringAppend [self #^ StringMaker stringBuffer]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (stringBuffer.append self.DISPLAY_INFO)
    (stringBuffer.append self.FULL)
    (stringBuffer.append self.commonLabels.WIDTH_LABEL)
    (stringBuffer.appendint (get self.full self.WIDTH))
    (stringBuffer.append self.commonSeps.SPACE)
    (stringBuffer.append self.FULL)
    (stringBuffer.append self.commonLabels.HEIGHT_LABEL)
    (stringBuffer.appendint (get self.full self.HEIGHT))
    (stringBuffer.append self.commonSeps.SPACE)
    (stringBuffer.append self.LAST)
    (stringBuffer.append self.commonLabels.WIDTH_LABEL)
    (stringBuffer.appendint (get self.last self.WIDTH))
    (stringBuffer.append self.commonSeps.SPACE)
    (stringBuffer.append self.LAST)
    (stringBuffer.append self.commonLabels.HEIGHT_LABEL)
    (stringBuffer.appendint (get self.last self.HEIGHT))
    (stringBuffer.append self.commonSeps.SPACE)
    (stringBuffer.append self.LAST_HALF)
    (stringBuffer.append self.commonLabels.WIDTH_LABEL)
    (stringBuffer.appendint (get self.lastHalf self.WIDTH))
    (stringBuffer.append self.commonSeps.SPACE)
    (stringBuffer.append self.LAST_HALF)
    (stringBuffer.append self.commonLabels.HEIGHT_LABEL)
    (stringBuffer.appendint (get self.lastHalf self.HEIGHT))
    (stringBuffer.append self.commonSeps.SPACE)
    (stringBuffer.append (if (java_predicate self "isPortrait") self.PORTRAIT self.LANDSCAPE))
    (return (str stringBuffer)))
  (defn getTop [self]
    (return self.top))
  (defn getLeft [self]
    (return self.left))
  (defn getLastWidth [self]
    (return (get self.last self.WIDTH)))
  (defn getLastHeight [self]
    (return (get self.last self.HEIGHT)))
  (defn getLastHalfWidth [self]
    (return (get self.lastHalf self.WIDTH)))
  (defn getLastHalfHeight [self]
    (return (get self.lastHalf self.HEIGHT)))
  (defn getCustomLastWidth [self]
    (return (get self.last self.CUSTOM_WIDTH)))
  (defn getCustomLastHeight [self]
    (return (get self.last self.CUSTOM_HEIGHT)))
  (defn getRawLastWidth [self]
    (return (get self.last self.WIDTH)))
  (defn getRawLastHeight [self]
    (return (get self.last self.HEIGHT)))
  (defn setCustom [self #^ int width #^ int height]
    (setv (get self.last self.CUSTOM_WIDTH) width)
    (setv (get self.lastHalf self.CUSTOM_WIDTH) (>> (int (get self.last self.CUSTOM_WIDTH)) (& (int 1) 31)))
    (setv (get self.last self.CUSTOM_HEIGHT) height)
    (setv (get self.lastHalf self.CUSTOM_HEIGHT) (>> (int (get self.last self.CUSTOM_HEIGHT)) (& (int 1) 31)))
    None)
  (defn setScalableListener [self #^ BaseScalable scalableListener]
    (setv self.scalableListener scalableListener)
    None)
  (defn getScalableListener [self]
    (return self.scalableListener))
  (defn getRatio [self]
    (return self.ratio))
  (defn getDisplayRatio [self]
    (return self.displayRatio))
  (defn setOffset [self #^ int left #^ int top]
    (setv self.left left)
    None)
  (defn getxOffset [self]
    (return self.xOffset))
  (defn getyOffset [self]
    (return self.yOffset)))

; from javax.microedition.lcdui.Displayable import Displayable
; from org.allbinary.AndroidUtil import AndroidUtil
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.graphics.displayable.event.DisplayChangeEvent import DisplayChangeEvent
; from org.allbinary.graphics.displayable.event.DisplayChangeEventHandler import DisplayChangeEventHandler
; from org.allbinary.graphics.displayable.event.LastDisplayChangeEventHandler import LastDisplayChangeEventHandler
; from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
; from org.allbinary.graphics.threed.SWTJOGLProcessor import SWTJOGLProcessor
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.os.GenericOperatingSystem import GenericOperatingSystem
; from org.allbinary.logic.system.os.OperatingSystemFactory import OperatingSystemFactory
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(import org.allbinary.graphics.displayable.BaseScalable [BaseScalable])
(defn _DisplayInfoSingleton_SINGLETON []
  (return (DisplayInfoSingleton)))

(lazy_static DisplayInfoSingleton "SINGLETON" _DisplayInfoSingleton_SINGLETON)

