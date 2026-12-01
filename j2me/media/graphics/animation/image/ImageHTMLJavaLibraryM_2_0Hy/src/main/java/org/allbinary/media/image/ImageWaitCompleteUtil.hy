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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import org.allbinary.media.image.ImageCompleteUtil [ImageCompleteUtil])
(defclass [java_inherited_overloads] ImageWaitCompleteUtil [ImageCompleteUtil]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "timeDelayHelper" None))
    (. (vars self) (setdefault "allTimeDelayHelper" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.timeDelayHelper (TimeDelayHelper 18000))
    (setv self.allTimeDelayHelper (TimeDelayHelper 120000))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn waitForImage [self image name]
    (import javax.microedition.lcdui.Image [Image])
    (self.timeDelayHelper.setStartTimeTNT)
    (self.waitForATime image name self.timeDelayHelper)
    None)
  (defn handleTimeout [self name]
    (when (java_predicate self.timeDelayHelper "isTimeTNT")
      (raise (Exception (+ "isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " name))))
    None)
  (defn waitForATime [self image name timeDelayHelper]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (import org.microemu.device.playn.PlaynImage [PlaynImage])
    (import playn.core.CoreImage [CoreImage])
    (setv playnImage image)
    (setv playnCoreImage (playnImage.getImage))
    (while (or (not (java_predicate playnCoreImage "isReady")) (<= (+ (playnCoreImage.width) (playnCoreImage.height)) 0))
      (when (java_predicate timeDelayHelper "isTimeTNT")
        (raise (Exception (+ "waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " name)))))
    (when (not (java_predicate image "isReady"))
      (image.init (image.getImage)))
    None)
  (defn waitForAll [self]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.GameFeatureImageCacheFactory [GameFeatureImageCacheFactory])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (import org.allbinary.util.HashtableUtil [HashtableUtil])
    (self.allTimeDelayHelper.setStartTimeTNT)
    (setv hashtable (. (GameFeatureImageCacheFactory.getInstance) (getHashtableP)))
    (setv objectArray (. (HashtableUtil.getInstance) (getKeysAsArray hashtable)))
    (setv size (len objectArray))
    (PreLogUtil.put (+ "Image Total: " (str size)) self "waitForAll")
    (for [index (range 0 size)]
      (self.waitForATime (hashtable.get (get objectArray index)) (get objectArray index) self.allTimeDelayHelper))
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.image.GameFeatureImageCacheFactory import GameFeatureImageCacheFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.HashtableUtil import HashtableUtil
; from org.microemu.device.playn.PlaynImage import PlaynImage
; from playn.core.CoreImage import CoreImage

