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
; package org.allbinary.graphics.canvas.transition.progress
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.displayable.event.DisplayChangeEventListener [DisplayChangeEventListener])
(import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
(defclass [java_inherited_overloads] AndroidBasicTitleProgressBar [#* (java_bases ProgressCanvas DisplayChangeEventListener)]
  (setv #^ str RESOURCE "ProgressImage")
  (setv #^ int background 0)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "showTitleProgressBarRunnable" None))
    (. (vars self) (setdefault "dismissTitleProgressBarRunnable" None))
    (. (vars self) (setdefault "titleProgressDialogPortionSetProgressRunnable" None))
    (. (vars self) (setdefault "titleProgressDialogSetProgressRunnable" None))
    (. (vars self) (setdefault "midletActivity" None))
    (. (vars self) (setdefault "portion" 0))
    (. (vars self) (setdefault "IMAGE" None))
    (. (vars self) (setdefault "image" None))
    (. (vars self) (setdefault "animation" None))
    None)
  (defn _init_fields [self]
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.NullImage [NullImage])
    (import org.allbinary.AndroidUtil [AndroidUtil])
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (import org.allbinary.thread.NullRunnable [NullRunnable])
    (setv self.showTitleProgressBarRunnable (NullRunnable.getInstance))
    (setv self.dismissTitleProgressBarRunnable (NullRunnable.getInstance))
    (setv self.titleProgressDialogPortionSetProgressRunnable (NullRunnable.getInstance))
    (setv self.titleProgressDialogSetProgressRunnable (NullRunnable.getInstance))
    (setv self.midletActivity AndroidUtil.NULL_ACTIVITY)
    (setv self.portion 0)
    (setv self.IMAGE (* [None] 4))
    (setv self.image NullImage.NULL_IMAGE)
    (setv self.animation (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)))
    None)
  (defn __init__ [self #^ str title #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.NullImage [NullImage])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler [DisplayChangeEventHandler])
    (. (super) (__init__ title backgroundBasicColor foregroundBasicColor))
    (__class__._init_fields self)
    (self.init)
    (. (DisplayChangeEventHandler.getInstance) (addListenerInterface self))
    (setv size (len self.IMAGE))
    (for [index (range 0 size)]
      (setv (get self.IMAGE index) NullImage.NULL_IMAGE))
    None)
  (defn init [self]
    (import org.allbinary.image.GameFeatureImageCacheFactory [GameFeatureImageCacheFactory])
    (import org.allbinary.image.ImageCacheFactory [ImageCacheFactory])
    (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
    (try
      (when (!= AndroidBasicTitleProgressBar.background 0)
        (. (ResourceUtil.getInstance) (addResource AndroidBasicTitleProgressBar.RESOURCE (int AndroidBasicTitleProgressBar.background)))
        (GameFeatureImageCacheFactory.init)
        (setv self.image (. (ImageCacheFactory.getInstance) (getWithKey AndroidBasicTitleProgressBar.RESOURCE))))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.INIT e)))
    None)
  (defn initActivity [self #^ Activity activity]
    (import org.allbinary.graphics.canvas.transition.progress.ShowTitleProgressBarRunnable [ShowTitleProgressBarRunnable])
    (import org.allbinary.graphics.canvas.transition.progress.DismissTitleProgressBarRunnable [DismissTitleProgressBarRunnable])
    (import org.allbinary.graphics.canvas.transition.progress.TitleProgressBarSetProgressRunnable [TitleProgressBarSetProgressRunnable])
    (import org.allbinary.graphics.canvas.transition.progress.TitleProgressBarPortionSetProgressRunnable [TitleProgressBarPortionSetProgressRunnable])
    (import android.app.Activity [Activity])
    (try
      (when (is-not self.midletActivity activity)
        (setv self.midletActivity activity)
        (setv self.showTitleProgressBarRunnable (ShowTitleProgressBarRunnable self.midletActivity self))
        (setv self.dismissTitleProgressBarRunnable (DismissTitleProgressBarRunnable self.midletActivity self))
        (setv self.titleProgressDialogSetProgressRunnable (TitleProgressBarSetProgressRunnable self.midletActivity self))
        (setv self.titleProgressDialogPortionSetProgressRunnable (TitleProgressBarPortionSetProgressRunnable self.midletActivity self))
        (self.loadProgressImages))
      (self.updateCurrent)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.INIT e)))
    None)
  (defn updateCurrent [self]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.animation.image.ImageAnimation [ImageAnimation])
    (try
      (cond
        (not (java_predicate self "isBackground"))
          (setv self.animation (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)))
        (!= AndroidBasicTitleProgressBar.background 0)
          (do
            (setv displayInfo (DisplayInfoSingleton.getInstance))
            (setv currentImage None)
            (if (java_predicate displayInfo "isPortrait")
              (setv currentImage (self.getImage 0))
              (setv currentImage (self.getImage 2)))
            (if (is currentImage None)
              (setv self.animation (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)))
              (setv self.animation (ImageAnimation currentImage (AnimationBehavior.getInstance))))))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.UPDATE e)))
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn onDisplayChangeEvent [self #^ DisplayChangeEvent displayChangeEvent]
    (import org.allbinary.logic.java.exception.ExceptionUtil [ExceptionUtil])
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (import org.allbinary.graphics.displayable.event.DisplayChangeEvent [DisplayChangeEvent])
    (try
      (self.loadProgressImages)
      (self.updateCurrent)
      (except [e Exception]
        (self.logUtil.putF (+ (if (is-not self.commonStrings.EXCEPTION_LABEL None) self.commonStrings.EXCEPTION_LABEL "null") (if (is-not (setx _js (. (ExceptionUtil.getInstance) (getStackTrace e))) None) _js "null")) self self.canvasStrings.ON_DISPLAY_CHANGE_EVENT)
        (setv self.animation (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)))))
    None)
  (defn loadProgressImages [self]
    (import org.allbinary.logic.java.exception.ExceptionUtil [ExceptionUtil])
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (try
      (setv displayInfo (DisplayInfoSingleton.getInstance))
      (setv lastWidth (displayInfo.getLastWidth))
      (setv lastHeight (displayInfo.getLastHeight))
      (if (displayInfo.isPortraitWH lastWidth lastHeight)
        (self.setImages 0 lastWidth lastHeight)
        (self.setImages 2 lastWidth lastHeight))
      (except [e ValueError]
        (self.logUtil.putF (+ "IllegalArgumentException " (if (is-not (setx _js (. (ExceptionUtil.getInstance) (getStackTrace e))) None) _js "null")) self "loadProgressImages")
        (setv self.animation (. (NullAnimationFactory.getFactoryInstance) (getInstance 0))))
      (except [e Exception]
        (self.logUtil.putF (+ (if (is-not self.commonStrings.EXCEPTION_LABEL None) self.commonStrings.EXCEPTION_LABEL "null") (if (is-not (setx _js (. (ExceptionUtil.getInstance) (getStackTrace e))) None) _js "null")) self "loadProgressImages")
        (setv self.animation (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)))))
    None)
  (defn isInitialized [self]
    (import org.allbinary.AndroidUtil [AndroidUtil])
    (if (!= self.midletActivity AndroidUtil.NULL_ACTIVITY)
      (return True)
      (return False))
    None)
  (defn start [self]
    (try
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.START_METHOD_NAME)
      (java_super_call (super) "start")
      (self.midletActivity.runOnUiThread self.showTitleProgressBarRunnable)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.START_METHOD_NAME e)))
    None)
  (defn end [self]
    (try
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.END_METHOD_NAME)
      (self.midletActivity.runOnUiThread self.dismissTitleProgressBarRunnable)
      (java_super_call (super) "end")
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.END_METHOD_NAME e)))
    None)
  (defn addEarlyPortion [self #^ int value #^ str text #^ int index]
    (import org.allbinary.AndroidUtil [AndroidUtil])
    (try
      (setv self.portion value)
      (java_super_call (super) "addEarlyPortion" value text index)
      (when (!= self.midletActivity AndroidUtil.NULL_ACTIVITY)
        (self.midletActivity.runOnUiThread self.titleProgressDialogPortionSetProgressRunnable))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.ADD_PORTION e)))
    None)
  (defn addPortion [self #^ int value #^ str text #^ int index]
    (try
      (setv self.portion value)
      (java_super_call (super) "addPortion" value text index)
      (self.midletActivity.runOnUiThread self.titleProgressDialogPortionSetProgressRunnable)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.ADD_PORTION e)))
    None)
  (defn addNormalPortion [self #^ int value #^ str text]
    (try
      (setv self.portion value)
      (java_super_call (super) "addNormalPortion" value text)
      (self.midletActivity.runOnUiThread self.titleProgressDialogPortionSetProgressRunnable)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.ADD_PORTION e)))
    None)
  (defn setValue [self #^ int value]
    (try
      (java_super_call (super) "setValue" value)
      (self.midletActivity.runOnUiThread self.titleProgressDialogSetProgressRunnable)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "setValue" e)))
    None)
  (defn waitUntilDisplayed [self]
    None)
  (defn setImages [self #^ int index #^ int lastWidth #^ int lastHeight]
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.NullImage [NullImage])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.MainFeatureFactory [MainFeatureFactory])
    (import org.allbinary.image.ImageCacheFactory [ImageCacheFactory])
    (import org.allbinary.media.image.ImageScaleUtil [ImageScaleUtil])
    (setv image self.image)
    (when (is-not image NullImage.NULL_IMAGE)
      (if (. (Features.getInstance) (isFeature (. (MainFeatureFactory.getInstance) FULL_SCREEN)))
        (when (is (get self.IMAGE index) NullImage.NULL_IMAGE)
          (self.IMAGE.__setitem__ index (. (ImageScaleUtil.getInstance) (createImage2 (ImageCacheFactory.getInstance) image (float lastWidth) (float (image.getWidth)) (- (float lastHeight) 20.0) (float (image.getHeight)) False))))
        (do
          (setv nextIndex (if (and (<= (setx _jw (+ index 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
          (when (is (get self.IMAGE nextIndex) NullImage.NULL_IMAGE)
            (self.IMAGE.__setitem__ nextIndex (. (ImageScaleUtil.getInstance) (createImage2 (ImageCacheFactory.getInstance) image (float lastWidth) (float (image.getWidth)) (- (float lastHeight) 28.0) (float (image.getHeight)) False)))))))
    None)
  (defn initOpenGL [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import javax.microedition.lcdui.NullImage [NullImage])
    (import org.allbinary.image.GameFeatureImageCacheFactory [GameFeatureImageCacheFactory])
    (import org.allbinary.image.PreResourceImageUtil [PreResourceImageUtil])
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.INIT)
    (setv self.image (. (GameFeatureImageCacheFactory.getInstance) (getWithKey AndroidBasicTitleProgressBar.RESOURCE)))
    (setv preResourceImageUtil (PreResourceImageUtil.getInstance))
    (setv size (len self.IMAGE))
    (for [index (range 0 size)]
      (when (is-not (get self.IMAGE index) NullImage.NULL_IMAGE)
        (self.IMAGE.__setitem__ index (preResourceImageUtil.encapsulate (get self.IMAGE index)))))
    (self.updateCurrent)
    None)
  (defn update [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import javax.microedition.lcdui.NullImage [NullImage])
    (import org.allbinary.image.GameFeatureImageCacheFactory [GameFeatureImageCacheFactory])
    (import org.allbinary.image.PreResourceImageUtil [PreResourceImageUtil])
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.UPDATE)
    (self.initOpenGL graphics)
    (setv self.image (. (GameFeatureImageCacheFactory.getInstance) (getWithKey AndroidBasicTitleProgressBar.RESOURCE)))
    (setv preResourceImageUtil (PreResourceImageUtil.getInstance))
    (setv size (len self.IMAGE))
    (for [index (range 0 size)]
      (when (is-not (get self.IMAGE index) NullImage.NULL_IMAGE)
        (preResourceImageUtil.update graphics (get self.IMAGE index))))
    None)
  (defn getImage [self #^ int index]
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.NullImage [NullImage])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.MainFeatureFactory [MainFeatureFactory])
    (setv image NullImage.NULL_IMAGE)
    (if (. (Features.getInstance) (isFeature (. (MainFeatureFactory.getInstance) FULL_SCREEN)))
      (setv image (get self.IMAGE index))
      (setv image (get self.IMAGE (+ index 1))))
    (return image))
  (defn paint2 [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (try
      (self.animation.paintXY graphics 0 20)
      (java_super_call (super) "paint2" graphics)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.canvasStrings.PAINT e)))
    None)
  (defn [staticmethod] setBackgroundResource [#^ int background]
    (setv AndroidBasicTitleProgressBar.background background)
    None)
  (defn setBackground [self #^ bool background]
    (java_super_call (super) "setBackground" background)
    (self.updateCurrent)
    None)
  (defn setPortion [self #^ int portion]
    (setv self.portion portion)
    None)
  (defn getPortion [self]
    (return self.portion)))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.NullImage import NullImage
; from android.app.Activity import Activity
; from org.allbinary.AndroidUtil import AndroidUtil
; from org.allbinary.image.GameFeatureImageCacheFactory import GameFeatureImageCacheFactory
; from org.allbinary.image.PreResourceImageUtil import PreResourceImageUtil
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.java.exception.ExceptionUtil import ExceptionUtil
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.MainFeatureFactory import MainFeatureFactory
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.displayable.event.DisplayChangeEvent import DisplayChangeEvent
; from org.allbinary.graphics.displayable.event.DisplayChangeEventHandler import DisplayChangeEventHandler
; from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
; from org.allbinary.media.image.ImageScaleUtil import ImageScaleUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.animation.image.ImageAnimation import ImageAnimation
; from org.allbinary.data.resource.ResourceUtil import ResourceUtil
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.thread.ARunnable import ARunnable
; from org.allbinary.thread.NullRunnable import NullRunnable

