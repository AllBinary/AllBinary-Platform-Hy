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
; package org.allbinary.logic.visual.media
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass MediaData []
  (setv #^ HashMap hashMap None)
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "type_" (vars self))
      (setv self.type_ None))
    (when (not-in "extension" (vars self))
      (setv self.extension None))
    None)
  (defn __init__ [self #^ str a_Name]
    (import org.allbinary.logic.visual.media.MediaTypeData [MediaTypeData])
    (__class__._init_fields self)
    (setv self.name a_Name)
    (setv self.extension (+ "." (if (is-not self.name None) self.name "null")))
    (setv self.type_ (. (MediaTypeData.getInstance) NOT_RESIZABLE_MEDIA))
    (MediaData.hashMap.put a_Name self)
    None)
  (defn getName [self]
    (return self.name))
  (defn getType [self]
    (return self.type_))
  (defn getExtension [self]
    (return self.extension))
  (defn isConvertableTo [self #^ MediaData mediaData]
    (import org.allbinary.logic.visual.media.MediaDataFactory [MediaDataFactory])
    (import org.allbinary.logic.visual.media.MediaDataFactory [MediaDataFactory])
    (when (and (is self (. (MediaDataFactory.getInstance) GIF)) (is mediaData (. (MediaDataFactory.getInstance) JPG)))
      (return True))
    (return False))
  (defn toString [self]
    (return (self.getName)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn [staticmethod] get [#^ str a_Name]
    (setv mediaData (MediaData.hashMap.get a_Name))
    (if (is-not mediaData None)
      (return mediaData)
      (raise (Exception "No Such MediaData")))
    None)
  (defn [staticmethod] getDefault []
    (import org.allbinary.logic.visual.media.MediaDataFactory [MediaDataFactory])
    (return (. (MediaDataFactory.getInstance) JPG)))
  (defn [staticmethod] toHashMap []
    (import java.util.HashMap [HashMap])
    (return MediaData.hashMap)))

; from java.util.HashMap import HashMap
; from org.allbinary.logic.StdUtil import StdUtil
(defn _MediaData_hashMap []
  (import java.util.HashMap [HashMap])
  (import org.allbinary.logic.StdUtil [StdUtil])
  (return (. (StdUtil.getInstance) (createHashMap))))

(lazy_static MediaData "hashMap" _MediaData_hashMap)

