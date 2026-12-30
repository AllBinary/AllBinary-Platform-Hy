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
; package org.allbinary.media.audio
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass PlayerQueue []
  (setv #^ str TOTAL "Sounds In Queue: ")
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.list_ (BasicArrayListD))
    (when (not-in "max" (vars self))
      (setv self.max 0))
    None)
  (defn __init__ [self #^ int max]
    (__class__._init_fields self)
    (setv self.max max)
    None)
  (defn add [self #^ Sound sound]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (try
      (when (not (self.list_.contains sound))
        (self.list_.add sound))
      (except [e Exception]
        (PreLogUtil.put self.commonStrings.EXCEPTION self self.commonStrings.ADD)))
    None)
  (defn process [self]
    (import org.allbinary.media.audio.NoSound [NoSound])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv sound (NoSound.getInstance))
    (try
      (setv played False)
      (when (> (self.list_.size) 0)
        (setv sound (self.list_.removeAt 0))
        (when (is-not sound None)
          (. (sound.getPlayerP) (start)))
        (while (> (self.list_.size) self.max)
          (self.list_.removeAt 0))
        (setv played True))
      (return played)
      (except [e Exception]
        (setv resource (. (StringUtil.getInstance) EMPTY_STRING))
        (when (is-not sound None)
          (setv resource (sound.getResource)))
        (PreLogUtil.put (str (. (StringMaker) (append self.commonStrings.EXCEPTION_LABEL) (append resource))) self self.commonStrings.PROCESS)
        (return False)))
    None)
  (defn clear [self]
    (self.list_.clear)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (return (str (. (StringMaker) (append PlayerQueue.TOTAL) (appendint (self.list_.size))))))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

