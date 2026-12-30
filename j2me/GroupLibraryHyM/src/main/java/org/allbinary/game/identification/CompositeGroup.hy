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
; package org.allbinary.game.identification
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass CompositeGroup []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "groupInterface" (vars self))
      (setv self.groupInterface None))
    (setv self.list_ (BasicArrayListD))
    None)
  (defn __init__ [self #^ Group groupInterface]
    (__class__._init_fields self)
    (setv self.groupInterface groupInterface)
    None)
  (defn clear [self]
    (self.list_.clear)
    None)
  (defn add [self #^ Group groupInterface]
    (import org.allbinary.game.identification.GroupCommonFactory [GroupCommonFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (setv groupCommonFactory (GroupCommonFactory.getInstance))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append groupCommonFactory.ADDING_LABEL)
    (stringBuffer.append (str groupInterface))
    (stringBuffer.append groupCommonFactory.TO_LABEL)
    (stringBuffer.append (. (StringUtil.getInstance) (toString self.groupInterface)))
    (self.logUtil.putF (str stringBuffer) self commonStrings.ADD)
    (self.list_.add groupInterface)
    None)
  (defn isInGroup [self #^ Group groupInterface]
    (if (self.list_.contains groupInterface)
      (return True)
      (return False))
    None)
  (defn getGroup [self]
    (return self.groupInterface)))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

