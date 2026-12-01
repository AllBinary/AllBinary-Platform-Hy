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
; package org.allbinary.graphics.canvas.transition.progress
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
(defclass [java_inherited_overloads] LazyProgressCanvas [ProgressCanvas]
  (defn __init__ [self title backgroundBasicColor foregroundBasicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ title backgroundBasicColor foregroundBasicColor))
    None)
  (defn start [self]
    (java_super_call (super) "start")
    (setv self.hasPainted False)
    None)
  (defn end [self]
    (import org.allbinary.image.ImageCacheFactory [ImageCacheFactory])
    (try
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.END_METHOD_NAME)
      (self.endActual)
      (setv self.paintable self.GAUGE_PAINTABLE)
      (. (ImageCacheFactory.getInstance) (runTask))
      (. (ImageCacheFactory.getInstance) (progressEnded))
      (except [e Exception]
        (self.logUtil.putF self.commonStrings.EXCEPTION self self.commonStrings.END_METHOD_NAME)))
    None)
  (defn inGame [self]
    (import org.allbinary.canvas.Processor [Processor])
    (setv self.inGameProcessor (Processor.getInstance))
    None)
  (defn endFromInitialLazyLoadingComplete [self]
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (java_super_call (super) "endFromInitialLazyLoadingComplete")
    (setv self.paintable (NullPaintable.getInstance))
    None)
  (defn endIfPaintedSinceStart [self]
    (when (and (= self.paintable self.GAUGE_PAINTABLE) self.hasPainted)
      (self.endFromInitialLazyLoadingComplete))
    None))

; from org.allbinary.canvas.Processor import Processor
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.paint.NullPaintable import NullPaintable
; from org.allbinary.image.ImageCacheFactory import ImageCacheFactory

