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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass ImageCacheBase []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.imageFactory (ImageFactory.getInstance))
    (setv self.hashtable (. (StdUtil.getInstance) (createHashtable)))
    (setv self.SIZE 128)
    (setv self.widths (* [0] self.SIZE))
    (setv self.heights (* [0] self.SIZE))
    (setv self.listOfList (* [None] self.SIZE))
    (setv self.availableListOfList (* [None] self.SIZE))
    (setv self.volume 0)
    (setv self.nextIndex 0)
    None)
  (defn __init__ [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
    (for [index (range (if (and (<= (setx _jw (- (len self.listOfList) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (self.listOfList.__setitem__ index (BasicArrayListD)))
    (for [index (range (if (and (<= (setx _jw (- (len self.availableListOfList) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (self.availableListOfList.__setitem__ index (BasicArrayListD)))
    None)
  (defn getImage [self #^ object resourceId]
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.NullImage [NullImage])
    (setv imageCanBeNull (self.hashtable.get resourceId))
    (when (is imageCanBeNull None)
      (return NullImage.NULL_IMAGE))
    (return imageCanBeNull))
  (defn releaseAll [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (for [index (range (if (and (<= (setx _jw (- (len self.listOfList) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (. (get self.availableListOfList index) (clear))
      (. (get self.availableListOfList index) (addAllList (get self.listOfList index))))
    (self.logUtil.putF (str (. (StringMaker) (append "ImageCache: ") (append (str self)))) self "releaseAll")
    None)
  (defn getIndexWH [self #^ int width #^ int height]
    (setv foundIndex (- 1))
    (setv size (len self.widths))
    (for [index (range 0 size)]
      (when (and (= (get self.widths index) width) (= (get self.heights index) height))
        (setv foundIndex index)
        (return foundIndex)))
    (return foundIndex))
  (defn getFromAvailable [self #^ int foundIndex #^ int width #^ int height]
    (import javax.microedition.lcdui.Image [Image])
    (import javax.microedition.lcdui.NullImage [NullImage])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (when (!= foundIndex (- 1))
      (when (> (. (get self.availableListOfList foundIndex) (size)) 0)
        (setv list_ (get self.availableListOfList foundIndex))
        (return (list_.removeAt (if (and (<= (setx _jw (- (list_.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))))
    (return NullImage.NULL_IMAGE))
  (defn get [self #^ str caller #^ int width #^ int height]
    (import javax.microedition.lcdui.Image [Image])
    (raise (RuntimeError)))
  (defn getWithKey [self #^ object key]
    (import javax.microedition.lcdui.Image [Image])
    (raise (RuntimeError)))
  (defn createImage [self #^ str caller #^ int width #^ int height]
    (import javax.microedition.lcdui.Image [Image])
    (return (self.imageFactory.createImage caller width height)))
  (defn createImageFromInputStream [self #^ object key #^ InputStream inputStream]
    (import java.io.InputStream [InputStream])
    (import javax.microedition.lcdui.Image [Image])
    (return (self.imageFactory.createImageFromInputStream key inputStream)))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (for [index (range (if (and (<= (setx _jw (- self.nextIndex 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv width (get self.widths index))
      (setv height (get self.heights index))
      (setv total (. (get self.listOfList index) (size)))
      (setv totalAvailable (. (get self.availableListOfList index) (size)))
      (stringBuffer.append " w: ")
      (stringBuffer.appendint width)
      (stringBuffer.append " h: ")
      (stringBuffer.appendint height)
      (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
      (stringBuffer.append (. (CommonLabels.getInstance) TOTAL_LABEL))
      (stringBuffer.appendint total)
      (stringBuffer.append " available: ")
      (stringBuffer.appendint totalAvailable))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn getHashtableP [self]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (return self.hashtable))
  (defn init [self #^ Image image]
    (import javax.microedition.lcdui.Image [Image])
    None)
  (defn initProgress [self]
    None))

; from java.io.InputStream import InputStream
; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.NullImage import NullImage
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.util.ABHashtable import ABHashtable
(import org.allbinary.image.ImageFactory [ImageFactory])

