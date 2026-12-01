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
    (setv self.ISREADY "isReady")
    (setv self.COMPLETE "Image loading complete for: ")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ImageCompleteUtil.instance))
  (defn waitForImage [self image name]
    (import javax.microedition.lcdui.Image [Image])
    None)
  (defn isReady [self image name timeDelayHelper]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (import org.microemu.device.playn.PlaynImage [PlaynImage])
    (import playn.core.CoreImage [CoreImage])
    (setv playnImage image)
    (setv playnCoreImage (playnImage.getImage))
    (when (or (not (java_predicate playnCoreImage "isReady")) (<= (+ (playnCoreImage.width) (playnCoreImage.height)) 0))
      (self.handleTimeout name)
      (return False))
    (when (not (java_predicate image "isReady"))
      (image.init (image.getImage))
      (when (not (java_predicate image "isReady"))
        (PreLogUtil.put (+ "Waiting for Not Ready Image: " (image.getName)) self self.ISREADY)))
    (setv commonStrings (CommonStrings.getInstance))
    (PreLogUtil.put (+ self.COMPLETE (image.getName)) self commonStrings.SUCCESS)
    (return True))
  (defn handleTimeout [self name]
    None)
  (defn waitForAll [self]
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.microemu.device.playn.PlaynImage import PlaynImage
; from playn.core.CoreImage import CoreImage
(defn _ImageCompleteUtil_instance []
  (return (ImageCompleteUtil)))

(lazy_static ImageCompleteUtil "instance" _ImageCompleteUtil_instance)

