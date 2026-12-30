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
; package org.allbinary.thread
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_new_inner])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.thread.BaseImageLoadingProcessor [BaseImageLoadingProcessor])
(import org.allbinary.thread.ABRunnable [ABRunnable])
(defclass [java_inherited_overloads] ConcurrentImageLoadingProcessor [BaseImageLoadingProcessor]
  (defclass [java_inherited_overloads] ImageCacheRunnable [ABRunnable]
    (defn _java_defaults [self]
      (. (vars self) (setdefault "imageCache" None))
      None)
    (defn _init_fields [self]
      (when (not-in "imageCache" (vars self))
        (setv self.imageCache None))
      None)
    (defn __init__ [self #^ ImageCache imageCache]
      (__class__._java_defaults self)
      (import org.allbinary.image.ImageCache [ImageCache])
      (. (super) (__init__))
      (__class__._init_fields self)
      (setv self.imageCache imageCache)
      None)
    (defn run [self]
      (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
      (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
      (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
      (import org.allbinary.string.CommonStrings [CommonStrings])
      (setv logUtil (LogUtil.getInstance))
      (try
        (self.setRunning True)
        (self.imageCache.waitForLoadNow)
        (self.imageCache.loadImages)
        (self.imageCache.loadRemainingAnimations)
        (self.setRunning False)
        (setv progressCanvas (ProgressCanvasFactory.getInstance))
        (when (not progressCanvas.inProgress)
          (progressCanvas.endFromInitialLazyLoadingComplete))
        (except [e Exception]
          (self.setRunning False)
          (setv commonStrings (CommonStrings.getInstance))
          (logUtil.put commonStrings.EXCEPTION self commonStrings.RUN e)))
      None))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "runnable" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "runnable" (vars self))
      (setv self.runnable None))
    None)
  (defn __init__ [self #^ ImageCache imageCache]
    (__class__._java_defaults self)
    (import org.allbinary.image.ImageCache [ImageCache])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.runnable (java_new_inner self ConcurrentImageLoadingProcessor.ImageCacheRunnable imageCache))
    None)
  (defn runTask [self]
    (import org.allbinary.thread.ImageThreadPool [ImageThreadPool])
    (when (not (java_predicate self.runnable "isRunning"))
      (. (ImageThreadPool.getInstance) (runTask self.runnable)))
    None))

; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
; from org.allbinary.image.ImageCache import ImageCache
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings

