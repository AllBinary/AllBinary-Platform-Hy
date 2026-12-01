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
; package org.allbinary.media.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ImageCompleteUtil []
  (setv #^ ImageCompleteUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv self.timeDelayHelper (TimeDelayHelper 18000))
    (setv self.allTimeDelayHelper (TimeDelayHelper 120000))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ImageCompleteUtil.instance))
  (defn waitForImage [self image name]
    (import javax.microedition.lcdui.Image [Image])
    (self.timeDelayHelper.setStartTime)
    (self.waitForATime image name self.timeDelayHelper)
    None)
  (defn isReady [self image name timeDelayHelper]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (import org.microemu.device.playn.PlaynImage [PlaynImage])
    (setv playnImage image)
    (when (and (not (java_predicate (playnImage.getImage) "isReady")) (= (+ (. (playnImage.getImage) (width)) (. (playnImage.getImage) (height))) 0))
      (when (java_predicate timeDelayHelper "isTime")
        (raise (Exception (+ "isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " name))))
      (return False))
    (return True))
  (defn waitForATime [self image name timeDelayHelper]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (import org.microemu.device.playn.PlaynImage [PlaynImage])
    (setv playnImage image)
    (while (and (not (java_predicate (playnImage.getImage) "isReady")) (= (+ (. (playnImage.getImage) (width)) (. (playnImage.getImage) (height))) 0))
      (when (java_predicate timeDelayHelper "isTime")
        (raise (Exception (+ "waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " name)))))
    None)
  (defn waitForAll [self]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.image.GameFeatureImageCacheFactory [GameFeatureImageCacheFactory])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.util.HashtableUtil [HashtableUtil])
    (self.allTimeDelayHelper.setStartTime)
    (setv hashtable (. (GameFeatureImageCacheFactory.getInstance) (getHashtable)))
    (setv objectArray (. (HashtableUtil.getInstance) (getKeysAsArray hashtable)))
    (setv size (len objectArray))
    (PreLogUtil.put (+ "Total: " (str size)) self "waitForAll")
    (for [index (range 0 size)]
      (self.waitForATime (hashtable.get (get objectArray index)) (get objectArray index) self.allTimeDelayHelper))
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.image.GameFeatureImageCacheFactory import GameFeatureImageCacheFactory
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.allbinary.util.HashtableUtil import HashtableUtil
; from org.microemu.device.playn.PlaynImage import PlaynImage
(defn _ImageCompleteUtil_instance []
  (return (ImageCompleteUtil)))

(lazy_static ImageCompleteUtil "instance" _ImageCompleteUtil_instance)

