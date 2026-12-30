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
(import org.allbinary.game.identification.GroupInterface [GroupInterface])
(defclass Group [GroupInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.name (. (StringUtil.getInstance) EMPTY_STRING))
    (when (not-in "teamId" (vars self))
      (setv self.teamId 0))
    (setv self.string (. (StringUtil.getInstance) EMPTY_STRING))
    None)
  (defn __init__ [self #^ str teamName #^ int teamId]
    (__class__._init_fields self)
    (setv self.teamId teamId)
    (self.setName teamName)
    None)
  (defn getGroupName [self]
    (return self.name))
  (defn setName [self #^ str name]
    (import org.allbinary.game.identification.GroupCommonFactory [GroupCommonFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv self.name name)
    (setv groupCommonFactory (GroupCommonFactory.getInstance))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append groupCommonFactory.GROUP_NAME_LABEL)
    (stringBuffer.append self.name)
    (stringBuffer.append groupCommonFactory.ID_LABEL)
    (stringBuffer.appendshort self.teamId)
    (setv self.string (str stringBuffer))
    None)
  (defn getGroupId [self]
    (return self.teamId))
  (defn toString [self]
    (return self.string))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil

