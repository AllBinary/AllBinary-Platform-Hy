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
; package org.allbinary.logic.communication.http.file.upload.media
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass UploadMediaSingleton []
  (setv #^ SynchObject CLASS_LOCK_OBJECT None)
  (setv #^ UploadMediaSingleton uploadMedia None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "readerFileTypesHashMap" (vars self))
      (setv self.readerFileTypesHashMap None))
    (when (not-in "writerFileTypesHashMap" (vars self))
      (setv self.writerFileTypesHashMap None))
    None)
  (defn __init__ [self]
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.visual.media.MediaData [MediaData])
    (import org.allbinary.logic.visual.media.MediaIOUtil [MediaIOUtil])
    (import org.allbinary.logic.visual.media.MediaTypeData [MediaTypeData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (setv self.readerFileTypesHashMap (. (StdUtil.getInstance) (createHashMap)))
    (setv self.writerFileTypesHashMap (. (StdUtil.getInstance) (createHashMap)))
    (setv hashMap (MediaData.toHashMap))
    (setv set (hashMap.keySet))
    (setv mediaDataNameArray (set.toArray))
    (setv size (len mediaDataNameArray))
    (for [index (range 0 size)]
      (setv mediaDataName (get mediaDataNameArray index))
      (setv mediaData (hashMap.get mediaDataName))
      (self.readerFileTypesHashMap.put (mediaData.getName) (mediaData.getType)))
    (setv mediaIOUtil (MediaIOUtil.getInstance))
    (setv RESIZABLE_MEDIA (. (MediaTypeData.getInstance) RESIZABLE_MEDIA))
    (setv readerFileTypes (mediaIOUtil.getReaderFormatNames))
    (for [index (range 0 (len readerFileTypes))]
      (self.readerFileTypesHashMap.put (get readerFileTypes index) RESIZABLE_MEDIA))
    (setv writerFileTypes (mediaIOUtil.getWriterFormatNames))
    (for [index (range 0 (len writerFileTypes))]
      (self.writerFileTypesHashMap.put (get writerFileTypes index) RESIZABLE_MEDIA))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) HTTPREQUEST))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "Supported Media Readers: ")
      (stringBuffer.append (str self.readerFileTypesHashMap))
      (stringBuffer.append " Writers: ")
      (stringBuffer.append (str self.writerFileTypesHashMap))
      (self.logUtil.putF (str stringBuffer) self self.commonStrings.CONSTRUCTOR))
    None)
  (defn [staticmethod] getInstance []
    (with [(java_monitor UploadMediaSingleton.CLASS_LOCK_OBJECT)]
      (when (is UploadMediaSingleton.uploadMedia None)
        (setv UploadMediaSingleton.uploadMedia (UploadMediaSingleton)))
      (return UploadMediaSingleton.uploadMedia))
    None)
  (defn isReaderSupported [self #^ str mediaFileType]
    (return (self.readerFileTypesHashMap.containsKey mediaFileType)))
  (defn isWriterSupported [self #^ str mediaFileType]
    (return (self.readerFileTypesHashMap.containsKey mediaFileType)))
  (defn isSupported [self #^ str mediaFileType]
    (return (and (self.isReaderSupported mediaFileType) (self.isWriterSupported mediaFileType))))
  (defn isMedia_j2 [self #^ str mediaFileType #^ str aMediaType]
    (return (and (self.isReaderMedia mediaFileType aMediaType) (self.isWriterMedia mediaFileType aMediaType))))
  (defn isReaderMedia [self #^ str mediaFileType #^ str aMediaType]
    (return (self.isMedia mediaFileType aMediaType self.readerFileTypesHashMap)))
  (defn isWriterMedia [self #^ str mediaFileType #^ str aMediaType]
    (return (self.isMedia mediaFileType aMediaType self.writerFileTypesHashMap)))
  (defn isMedia_j3 [self #^ str mediaFileType #^ str aMediaType #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (if (hashMap.containsKey mediaFileType)
      (do
        (setv mediaType (hashMap.get mediaFileType))
        (if (= (java_compare_to mediaType aMediaType) 0)
          (return True)
          (return False)))
      (return False))
    None)
  (defn isMedia [self #* args]
    (setv implementation (__class__.__dict__.get (+ "isMedia_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (isMedia #* args)))))

; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.visual.media.MediaData import MediaData
; from org.allbinary.logic.visual.media.MediaIOUtil import MediaIOUtil
; from org.allbinary.logic.visual.media.MediaTypeData import MediaTypeData
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from org.allbinary.thread.SynchObject import SynchObject
(defn _UploadMediaSingleton_CLASS_LOCK_OBJECT []
  (import org.allbinary.thread.SynchObject [SynchObject])
  (return (SynchObject)))

(lazy_static UploadMediaSingleton "CLASS_LOCK_OBJECT" _UploadMediaSingleton_CLASS_LOCK_OBJECT)

