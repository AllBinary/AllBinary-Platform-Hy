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
; package org.allbinary.image
(import __future__ [annotations])
(import time)
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_new_inner])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.canvas.Processor [Processor])
(import org.allbinary.image.ImageCacheBase [ImageCacheBase])
(defclass [java_inherited_overloads] ImageCache [ImageCacheBase]
  (setv #^ ImageCache NULL_IMAGE_CACHE None)
  (setv _lock (threading.RLock))
  (defclass [java_inherited_overloads] NotHTMLProcessor [Processor]
    (defn __init__ [self]
      (. (super) (__init__))
      None)
    (defn process [self]
      (self._java_outer.concurrentImageLoadingProcessor.runTask)
      None))
  (defclass [java_inherited_overloads] NotHTMLEndProcessor [Processor]
    (defn __init__ [self]
      (. (super) (__init__))
      None)
    (defn process [self]
      (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
      (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
      (setv progressCanvas (ProgressCanvasFactory.getInstance))
      (progressCanvas.endIfPaintedSinceStart)
      None))
  (defclass [java_inherited_overloads] HTMLEndProcessor [Processor]
    (defn __init__ [self]
      (. (super) (__init__))
      None)
    (defn process [self]
      (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
      (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
      (setv size self._java_outer.gdResources.currentLayoutRequiredTotal)
      (cond
        (= size 0)
          (do
            (setv progressCanvas (ProgressCanvasFactory.getInstance))
            (progressCanvas.endIfPaintedSinceStart))
        (> self._java_outer.totalLoaded (int (/ size 12)))
          (do
            (setv progressCanvas (ProgressCanvasFactory.getInstance))
            (progressCanvas.endIfPaintedSinceStart)
            (setv self._java_outer.endProcessor (java_new_inner self ImageCache.NotHTMLEndProcessor))))
      None))
  (defclass [java_inherited_overloads] FirstProcessor [Processor]
    (defn __init__ [self]
      (. (super) (__init__))
      None)
    (defn process [self]
      (self._java_outer.firstProcess)
      None))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "tsUtil" None))
    (. (vars self) (setdefault "concurrentImageLoadingProcessor" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "commonSeps" None))
    (. (vars self) (setdefault "resourceUtil" None))
    (. (vars self) (setdefault "gameGlobalsFactory" None))
    (. (vars self) (setdefault "gdResources" None))
    (. (vars self) (setdefault "loadNowList" None))
    (. (vars self) (setdefault "loadSoonList" None))
    (. (vars self) (setdefault "loadList" None))
    (. (vars self) (setdefault "loadAfterList" None))
    (. (vars self) (setdefault "lock" None))
    (. (vars self) (setdefault "firstTime" False))
    (. (vars self) (setdefault "totalLoaded" 0))
    (. (vars self) (setdefault "progressEnded" False))
    (. (vars self) (setdefault "hasAnyLazyAnimationFactories" False))
    (. (vars self) (setdefault "processor" None))
    (. (vars self) (setdefault "endProcessor" None))
    (. (vars self) (setdefault "LOAD_IMAGE_FOR_ANIMATION" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.canvas.GameGlobalsFactory [GameGlobalsFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
    (import org.allbinary.game.gd.resource.GDResources [GDResources])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.thread.ConcurrentImageLoadingProcessor [ConcurrentImageLoadingProcessor])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.tsUtil (TsUtil.getInstance))
    (setv self.concurrentImageLoadingProcessor (ConcurrentImageLoadingProcessor self))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.commonSeps (CommonSeps.getInstance))
    (setv self.resourceUtil (ResourceUtil.getInstance))
    (setv self.gameGlobalsFactory (GameGlobalsFactory.getInstance))
    (setv self.gdResources (GDResources.getInstance))
    (setv self.loadNowList (BasicArrayListD))
    (setv self.loadSoonList (BasicArrayListD))
    (setv self.loadList (BasicArrayListD))
    (setv self.loadAfterList (BasicArrayListD))
    (setv self.lock (SynchObject))
    (setv self.firstTime True)
    (setv self.totalLoaded 0)
    (setv self.progressEnded False)
    (setv self.hasAnyLazyAnimationFactories False)
    (setv self.processor (java_new_inner self FirstProcessor))
    (setv self.endProcessor (Processor.getInstance))
    (setv self.LOAD_IMAGE_FOR_ANIMATION "Load Image Animation")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn firstProcess [self]
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv logUtil (LogUtil.getInstance))
    (setv isHTML (java_predicate J2MEUtil "isHTML"))
    (if isHTML
      (do
        (setv self.processor (Processor.getInstance))
        (setv self.endProcessor (java_new_inner self ImageCache.HTMLEndProcessor)))
      (do
        (setv self.processor (java_new_inner self ImageCache.NotHTMLProcessor))
        (setv self.endProcessor (java_new_inner self ImageCache.NotHTMLEndProcessor))
        (try
          (self.runTask)
          (except [e Exception]
            (logUtil.putF self.commonStrings.EXCEPTION self self.commonStrings.END_METHOD_NAME)))))
    None)
  (defn addListener [self renderer]
    None)
  (defn waitForLoadNow [self]
    (import org.allbinary.game.canvas.ABToGBUtil [ABToGBUtil])
    (import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas [AllBinaryGameCanvas])
    (when self.firstTime
      (setv abToGBUtil (ABToGBUtil.getInstance))
      (setv abCanvas abToGBUtil.abCanvas)
      (while (and (java_predicate self.loadNowList "isEmpty") (or (not (java_predicate abCanvas "isInitialized")) (and (java_predicate abCanvas "isInitialized") self.hasAnyLazyAnimationFactories)) (not self.progressEnded))
        (time.sleep (/ 120 1000)))
      (setv self.firstTime False))
    None)
  (defn loadImageForAnimation [self]
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.animation.image.LazyImageRotationAnimation [LazyImageRotationAnimation])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv lazyImageRotationAnimation None)
    (with [(java_monitor self.lock)]
      (when (java_predicate self.loadNowList "isEmpty")
        (self.endProcessor.process)
        (if (java_predicate self.loadSoonList "isEmpty")
          (if (java_predicate self.loadAfterList "isEmpty")
            (do
              (cond
                self.firstTime
                  None
                self.gameGlobalsFactory.newCanvas
                  None
                True
                  (self.loadNextImage))
              (return))
            (do
              (setv lazyImageRotationAnimation (self.loadAfterList.get 0))
              (when (self.loadImageForLazyAnimation lazyImageRotationAnimation)
                (self.loadAfterList.remove lazyImageRotationAnimation))))
          (do
            (setv lazyImageRotationAnimation (self.loadSoonList.get 0))
            (when (self.loadImageForLazyAnimation lazyImageRotationAnimation)
              (self.loadSoonList.remove lazyImageRotationAnimation))))
        (return))
      (setv lazyImageRotationAnimation (self.loadNowList.get 0)))
    (when (self.loadImageForLazyAnimation lazyImageRotationAnimation)
      (with [(java_monitor self.lock)]
        (self.loadNowList.remove lazyImageRotationAnimation))
      (when (!= lazyImageRotationAnimation.layoutIndex 0)
        (setv list_ (self.getAssociated lazyImageRotationAnimation))
        (with [(java_monitor self.lock)]
          (setv size (list_.size))
          (when (> size 0)
            (self.loadSoonList.addAllList list_))))
      (setv progressCanvas (ProgressCanvasFactory.getInstance))
      (setv isHTML (java_predicate J2MEUtil "isHTML"))
      (if (and (java_predicate self.loadNowList "isEmpty") (or (not isHTML) self.firstTime))
        (progressCanvas.endFromInitialLazyLoadingComplete)
        (when (= (% self.totalLoaded 10) 0)
          (progressCanvas.addNormalPortion 1 self.LOAD_IMAGE_FOR_ANIMATION))))
    None)
  (defn loadImages [self]
    (while (or (not (java_predicate self.loadList "isEmpty")) (not (java_predicate self.loadNowList "isEmpty")))
      (self.loadImageForAnimations)
      (self.loadNextImage))
    None)
  (defn loadImageForAnimations [self]
    (while (not (java_predicate self.loadNowList "isEmpty"))
      (self.loadImageForAnimation))
    None)
  (defn loadRemainingAnimations [self]
    (import org.allbinary.animation.image.LazyImageRotationAnimation [LazyImageRotationAnimation])
    (while (or (not (java_predicate self.loadAfterList "isEmpty")) (not (java_predicate self.loadNowList "isEmpty")))
      (while (not (java_predicate self.loadNowList "isEmpty"))
        (self.loadImageForAnimation))
      (setv lazyImageRotationAnimation None)
      (with [(java_monitor self.lock)]
        (when (not (java_predicate self.loadAfterList "isEmpty"))
          (setv lazyImageRotationAnimation (self.loadAfterList.removeAt 0))))
      (when (is-not lazyImageRotationAnimation None)
        (self.loadImageForLazyAnimation lazyImageRotationAnimation)))
    None)
  (defn loadImageForLazyAnimation [self lazyImageRotationAnimation]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.image.LazyImageRotationAnimation [LazyImageRotationAnimation])
    (setv image (lazyImageRotationAnimation.animationInterfaceFactoryInterface.getImage))
    (when (self.loadImage image)
      (lazyImageRotationAnimation.setRealAnimation)
      (return True))
    (return False))
  (defn loadNextImage [self]
    (import javax.microedition.lcdui.Image [Image])
    (setv image None)
    (with [(java_monitor self.lock)]
      (when (= (self.loadList.size) 0)
        (return))
      (setv image (self.loadList.removeAt 0)))
    (self.loadImage image)
    None)
  (defn loadImage [self image]
    (import javax.microedition.lcdui.Image [Image])
    (if (java_predicate image "isReady")
      (return True)
      (if (is-not (image.getImage) None)
        (when (image.setReady)
          (when (java_predicate image "isReady")
            (+= self.totalLoaded 1)
            (return True)))
        (do
          (setv key (image.getName))
          (setv image2 (self.creatImage key))
          (if (java_predicate image2 "isReady")
            (do
              (self.init image image2)
              (return True))
            (image.setImage (image2.getImage))))))
    (return False))
  (defn init [self image image2]
    (import javax.microedition.lcdui.Image [Image])
    (image.init (image2.getImage))
    None)
  (defn creatImage [self key]
    (import org.allbinary.image.ImageFactory [ImageFactory])
    (import java.io.InputStream [InputStream])
    (import javax.microedition.lcdui.Image [Image])
    (setv inputStream (self.resourceUtil.getResourceAsStream key))
    (setv image (. (ImageFactory.getInstance) (createImageFromInputStream inputStream)))
    (image.setName key)
    (return image))
  (defn get [self caller width height]
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.NullImage [NullImage])
    (setv foundIndex (self.getIndexWH width height))
    (setv image (self.getFromAvailable foundIndex width height))
    (when (= image NullImage.NULL_IMAGE)
      (+= self.volume (* width height))
      (when (> self.volume 32000)
        (self.tsUtil.gc)
        (setv self.volume 0))
      (setv image (self.createImage caller width height))
      (when (> self.nextIndex (- (len self.widths) 1))
        (when (= foundIndex (- 1))
          (setv foundIndex self.nextIndex)
          (setv (get self.widths self.nextIndex) width)
          (setv (get self.heights self.nextIndex) height)
          (+= self.nextIndex 1))
        (. (get self.listOfList foundIndex) (add image))))
    (return image))
  (defn getWithKey [self key]
    (import java.io.InputStream [InputStream])
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.NullImage [NullImage])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.system.Memory [Memory])
    (setv image (self.getImage key))
    (when (= image NullImage.NULL_IMAGE)
      (setv inputStream None)
      (try
        (setv image (self.createImageFromInputStream key inputStream))
        (except [e Exception]
          (self.logUtil.put "Exception: Trying Again After GC" self self.commonStrings.GET e)
          (self.logUtil.putF (str (. (StringMaker) (append "InputStream: ") (append (. (StringUtil.getInstance) (toString inputStream))))) self self.commonStrings.GET)
          (self.tsUtil.gc)
          (self.tsUtil.gc)
          (self.logUtil.putF (Memory.getInfo) self self.commonStrings.GET)
          (time.sleep (/ 100 1000))
          (setv image (self.createImageFromInputStream key inputStream))))
      (self.hashtable.put key image))
    (return image))
  (defn getIndex [self key]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.game.gd.resource.GDResources [GDResources])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv gdResources (GDResources.getInstance))
    (setv resourceStringArray gdResources.resourceStringArray)
    (setv size (len resourceStringArray))
    (for [index (range 0 size)]
      (when (= (get resourceStringArray index) key)
        (return index)))
    (self.logUtil.putF (str (. (StringMaker) (append "unable to find key: ") (append (. (StringUtil.getInstance) (toString key))))) self self.commonStrings.RUN)
    (raise (RuntimeError)))
  (defn createImageFromInputStream [self key inputStream]
    (import java.io.InputStream [InputStream])
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.game.gd.resource.GDLazyResources [GDLazyResources])
    (setv gdLazyResources (GDLazyResources.getInstance))
    (setv resourceStringArray gdLazyResources.requiredResourcesBeforeLoadingArray)
    (setv size (len resourceStringArray))
    (for [index (range 0 size)]
      (when (= key (get resourceStringArray index))
        (return (self.creatImage key))))
    (self.runTask)
    (setv index (self.getIndex key))
    (setv width (get gdLazyResources.imageResourceWidthArray index))
    (setv height (get gdLazyResources.imageResourceHeightArray index))
    (setv image (self.createImageLater key width height))
    (with [(java_monitor self.lock)]
      (self.loadList.add image))
    (return image))
  (defn createImageLater [self key width height]
    (import javax.microedition.lcdui.Image [Image])
    (return (Image.createImageLater key width height)))
  (defn getAssociated [self lazyImageRotationAnimation]
    (import org.allbinary.animation.image.LazyImageRotationAnimation [LazyImageRotationAnimation])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv list_ (BasicArrayListD))
    (with [(java_monitor self.lock)]
      (setv lazyImageRotationAnimation2 None)
      (setv size (self.loadAfterList.size))
      (for [index (range 0 size)]
        (setv lazyImageRotationAnimation2 (self.loadAfterList.get index))
        (when (= lazyImageRotationAnimation2.instanceId lazyImageRotationAnimation.instanceId)
          (list_.add lazyImageRotationAnimation2)))
      (setv size2 (list_.size))
      (for [index (range 0 size2)]
        (self.loadAfterList.remove (list_.get index))))
    (return list_))
  (defn add [self lazyImageRotationAnimation]
    (import org.allbinary.animation.image.LazyImageRotationAnimation [LazyImageRotationAnimation])
    (with [(java_monitor self.lock)]
      (self.loadAfterList.add lazyImageRotationAnimation))
    None)
  (defn insertFirst [self lazyImageRotationAnimation]
    (import org.allbinary.animation.image.LazyImageRotationAnimation [LazyImageRotationAnimation])
    (if (self.loadNowList.contains lazyImageRotationAnimation)
      None
      (with [(java_monitor self.lock)]
        (self.loadNowList.add lazyImageRotationAnimation)
        (self.loadAfterList.remove lazyImageRotationAnimation)))
    (self.runTask)
    None)
  (defn progressEnded [self]
    (setv self.progressEnded True)
    None)
  (defn runTask [self]
    (self.processor.process)
    None)
  (defn initProgress [self]
    (when self.firstTime
      (setv self.firstTime False))
    None)
  (defn isLazy [self]
    (return True)))

; from java.io.InputStream import InputStream
; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.NullImage import NullImage
; from org.allbinary.J2MEUtil import J2MEUtil
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.animation.image.LazyImageRotationAnimation import LazyImageRotationAnimation
; from org.allbinary.canvas.GameGlobalsFactory import GameGlobalsFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.data.resource.ResourceUtil import ResourceUtil
; from org.allbinary.game.canvas.ABToGBUtil import ABToGBUtil
; from org.allbinary.game.displayable.canvas.AllBinaryGameCanvas import AllBinaryGameCanvas
; from org.allbinary.game.gd.resource.GDLazyResources import GDLazyResources
; from org.allbinary.game.gd.resource.GDResources import GDResources
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.system.Memory import Memory
; from org.allbinary.thread.BaseImageLoadingProcessor import BaseImageLoadingProcessor
; from org.allbinary.thread.ConcurrentImageLoadingProcessor import ConcurrentImageLoadingProcessor
; from org.allbinary.thread.SynchObject import SynchObject
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.ABSystemWrapper import ABSystemWrapper
(defn _ImageCache_NULL_IMAGE_CACHE []
  (return (ImageCache)))

(lazy_static ImageCache "NULL_IMAGE_CACHE" _ImageCache_NULL_IMAGE_CACHE)

