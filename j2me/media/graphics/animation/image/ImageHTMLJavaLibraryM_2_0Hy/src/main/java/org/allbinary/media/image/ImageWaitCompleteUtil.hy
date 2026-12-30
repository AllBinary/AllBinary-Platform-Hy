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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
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
  (defn waitForImage [self #^ Image image #^ str name]
    (import javax.microedition.lcdui.Image [Image])
    (self.timeDelayHelper.setStartTimeTNT)
    (self.waitForATime image name self.timeDelayHelper)
    None)
  (defn handleTimeout [self #^ str name]
    (when (java_predicate self.timeDelayHelper "isTimeTNT")
      (raise (Exception (+ "isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " (if (is-not name None) name "null")))))
    None)
  (defn waitForATime [self #^ Image image #^ str name #^ TimeDelayHelper timeDelayHelper]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (import org.microemu.device.playn.PlaynImage [PlaynImage])
    (import playn.core.CoreImage [CoreImage])
    (setv playnImage image)
    (setv playnCoreImage (playnImage.getImage))
    (while (or (not (java_predicate playnCoreImage "isReady")) (<= (+ (playnCoreImage.width) (playnCoreImage.height)) 0))
      (when (java_predicate timeDelayHelper "isTimeTNT")
        (raise (Exception (+ "waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: " (if (is-not name None) name "null"))))))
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

