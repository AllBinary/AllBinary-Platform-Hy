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
; package org.allbinary.game.input.mapping
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass InputMapping []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.hashtable (. (StdUtil.getInstance) (createHashtable)))
    (setv self.mappedList (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getTotalMapped [self]
    (return (self.hashtable.size)))
  (defn isDefaultNew [self]
    (return False))
  (defn getDefault [self]
    (import org.allbinary.game.input.mapping.InputToGameKeyMapping [InputToGameKeyMapping])
    (return (InputToGameKeyMapping.getNullInstance)))
  (defn removeAll [self]
    (self.hashtable.clear)
    (self.mappedList.clear)
    None)
  (defn remove [self #^ Input input #^ Input mappedToInput]
    (import org.allbinary.game.input.Input [Input])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv stringBuffer (StringMaker))
    (setv stringUtil (StringUtil.getInstance))
    (stringBuffer.append (. (CommonLabels.getInstance) START_LABEL))
    (stringBuffer.append (stringUtil.toString input))
    (stringBuffer.append " == ")
    (stringBuffer.append (stringUtil.toString mappedToInput))
    (self.logUtil.putF (str stringBuffer) self "InputMapping::remove")
    (setv list_ (self.getMappedInput input))
    (if (list_.contains mappedToInput)
      (do
        (list_.remove mappedToInput)
        (self.mappedList.remove mappedToInput)
        (stringBuffer.delete 0 (stringBuffer.length))
        (stringBuffer.append "Removed: ")
        (stringBuffer.append (stringUtil.toString input))
        (stringBuffer.append " == ")
        (stringBuffer.append (stringUtil.toString mappedToInput))
        (self.logUtil.putF (str stringBuffer) self "InputMapping::remove"))
      (do
        (stringBuffer.delete 0 (stringBuffer.length))
        (stringBuffer.append "Not Deleted: ")
        (stringBuffer.append (stringUtil.toString input))
        (stringBuffer.append " == ")
        (stringBuffer.append (stringUtil.toString mappedToInput))
        (self.logUtil.putF (str stringBuffer) self "InputMapping::remove")))
    None)
  (defn addMapping [self #^ InputToGameKeyMapping inputToGameKeyMapping]
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn add [self #^ Input input #^ Input mappedToInput]
    (import org.allbinary.game.input.Input [Input])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv list_ (self.getMappedInput input))
    (when (not (list_.contains mappedToInput))
      (list_.add mappedToInput)
      (self.mappedList.add mappedToInput))
    None)
  (defn isMapped [self #^ Input input]
    (import org.allbinary.game.input.Input [Input])
    (return (self.mappedList.contains input)))
  (defn getMappedInput [self #^ Input id]
    (import org.allbinary.game.input.Input [Input])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv mappingInputCanBeNullList (self.hashtable.get id))
    (when (is mappingInputCanBeNullList None)
      (setv list_ (BasicArrayListD))
      (self.hashtable.put id list_)
      (return list_))
    (return mappingInputCanBeNullList))
  (defn getHashtable [self]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (return self.hashtable)))

; from org.allbinary.game.input.Input import Input
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.util.ABHashtable import ABHashtable

