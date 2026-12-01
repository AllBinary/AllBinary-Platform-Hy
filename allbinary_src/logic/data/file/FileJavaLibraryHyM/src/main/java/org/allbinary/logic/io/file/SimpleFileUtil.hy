; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.logic.io.file
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass SimpleFileUtil []
  (setv #^ SimpleFileUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.NULL_WRITER (SimpleFileUtil.nullWriter))
    (setv self.NULL_READER (SimpleFileUtil.nullReader))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.nullUtil (NullUtil.getInstance))
    (setv self.streamUtil (StreamUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return SimpleFileUtil.instance))
  (defn [staticmethod] nullOutputStream []
    (import java.io.OutputStream [OutputStream])
    (import org.allbinary.logic.io.NullOutputStream [NullOutputStream])
    (return NullOutputStream.NULL_OUTPUT_STREAM))
  (defn [staticmethod] nullWriter []
    (import java.io.Writer [Writer])
    (import org.allbinary.logic.io.NullWriter [NullWriter])
    (return NullWriter.NULL_WRITER))
  (defn [staticmethod] nullReader []
    (import java.io.Reader [Reader])
    (import org.allbinary.logic.io.NullReader [NullReader])
    (return NullReader.NULL_READER))
  (defn loadFileAsList [self inputStream max byteArray1]
    (import java.io.InputStream [InputStream])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return (self.loadFileAsListReturnLine inputStream max byteArray1 0)))
  (defn loadFileAsListReturnLine [self inputStream max byteArray1 includeReturnLine]
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (import java.io.InputStream [InputStream])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv stringList (BasicArrayListD))
    (when (is inputStream None)
      (return stringList))
    (setv byteArray self.nullUtil.NULL_BYTE_ARRAY)
    (try
      (setv outputStream2 (ByteArrayOutputStream max))
      (setv byteArray (self.streamUtil.getByteArray inputStream outputStream2 byteArray1))
      (self.streamUtil.close inputStream)
      (except [e Exception]
        (self.streamUtil.close inputStream)
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.ADD e)))
    (when (is byteArray None)
      (return stringList))
    (setv size (len byteArray))
    (setv index 0)
    (setv startIndex 0)
    (setv returnLine 0)
    (while (< index size)
      (setv startIndex index)
      (while (and (< index (- size 1)) (!= (get byteArray index) (ord "\n")))
        (+= index 1))
      (when (= includeReturnLine 0)
        (if (and (> index 0) (= (get byteArray (- index 1)) (ord "\r")))
          (setv returnLine 1)
          (setv returnLine 0)))
      (setv s (. (bytes byteArray startIndex (- (+ index includeReturnLine) returnLine startIndex)) (decode)))
      (stringList.add s)
      (+= index 1))
    (return stringList))
  (defn createStringFromArrayOfStrings [self stringArray]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringMaker (StringMaker))
    (setv size (len stringArray))
    (for [index (range 0 size)]
      (stringMaker.append (get stringArray index)))
    (return (str stringMaker))))

; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
; from java.io.InputStream import InputStream
; from java.io.OutputStream import OutputStream
; from java.io.Reader import Reader
; from java.io.Writer import Writer
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.NullOutputStream import NullOutputStream
; from org.allbinary.logic.io.NullReader import NullReader
; from org.allbinary.logic.io.NullWriter import NullWriter
; from org.allbinary.logic.io.StreamUtil import StreamUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _SimpleFileUtil_instance []
  (return (SimpleFileUtil)))

(lazy_static SimpleFileUtil "instance" _SimpleFileUtil_instance)

