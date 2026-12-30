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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.image.ImageCacheBase [ImageCacheBase])
(defclass [java_inherited_overloads] ImageCache [ImageCacheBase]
  (setv #^ ImageCache NULL_IMAGE_CACHE None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "systemWrapper" None))
    (. (vars self) (setdefault "tsUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.ABSystemWrapper [ABSystemWrapper])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.systemWrapper (ABSystemWrapper.getInstance))
    (setv self.tsUtil (TsUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn get_j3 [self #^ str caller #^ int width #^ int height]
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.NullImage [NullImage])
    (setv foundIndex (self.getIndexWH width height))
    (setv image (self.getFromAvailable foundIndex width height))
    (when (is image NullImage.NULL_IMAGE)
      (setv self.volume (if (and (<= (setx _jw (+ self.volume (* width height))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (when (> self.volume 32000)
        (self.tsUtil.gc)
        (setv self.volume 0))
      (setv image (self.createImage caller width height))
      (when (= foundIndex (- 1))
        (setv foundIndex self.nextIndex)
        (setv (get self.widths self.nextIndex) width)
        (setv (get self.heights self.nextIndex) height)
        (setv self.nextIndex (if (!= self.nextIndex 2147483647) (+ self.nextIndex 1) (- 2147483648))))
      (. (get self.listOfList foundIndex) (add image)))
    (return image))
  (defn get_j1 [self #^ object key]
    (import java.io.InputStream [InputStream])
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.NullImage [NullImage])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
    (import org.allbinary.system.Memory [Memory])
    (setv resourceUtil (ResourceUtil.getInstance))
    (setv resourceId (resourceUtil.getResourceId key))
    (setv image (self.getImage resourceId))
    (when (is image NullImage.NULL_IMAGE)
      (setv inputStream None)
      (try
        (self.logUtil.putF (Memory.getInfo) self self.commonStrings.GET)
        (setv image (self.createImage key inputStream))
        (except [e Exception]
          (self.logUtil.put "Exception: Trying Again After GC" self self.commonStrings.GET e)
          (self.logUtil.putF (str (. (StringMaker) (append "InputStream: ") (append (str inputStream)))) self self.commonStrings.GET)
          (self.tsUtil.gc)
          (self.tsUtil.gc)
          (self.logUtil.putF (Memory.getInfo) self self.commonStrings.GET)
          (time.sleep (/ 100 1000))
          (setv image (self.createImage key inputStream))))
      (self.hashtable.put resourceId image))
    (return image))
  (defn get [self #* args]
    (setv implementation (__class__.__dict__.get (+ "get_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (get #* args))))
  (defn getIndex [self #^ object key]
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
  (defn createImage [self #^ object key #^ InputStream inputStream]
    (import java.io.InputStream [InputStream])
    (import javax.microedition.lcdui.Image [Image])
    (return (Image.createImageLater key (- 1) (- 1))))
  (setv _declared_createImage createImage)
  (defn createImage [self #* args #** kwargs]
    (when (and (= (+ (len args) (len kwargs)) 2) (or kwargs (and True (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "InputStream")))))))
      (return (__class__._declared_createImage self #* args #** kwargs)))
    (return (. (super) (createImage #* args #** kwargs))))
  (defn isLazy [self]
    (raise (RuntimeError))))

; from java.io.InputStream import InputStream
; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.NullImage import NullImage
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.data.resource.ResourceUtil import ResourceUtil
; from org.allbinary.game.gd.resource.GDResources import GDResources
; from org.allbinary.logic.ABSystemWrapper import ABSystemWrapper
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.system.Memory import Memory
(defn _ImageCache_NULL_IMAGE_CACHE []
  (return (ImageCache)))

(lazy_static ImageCache "NULL_IMAGE_CACHE" _ImageCache_NULL_IMAGE_CACHE)

