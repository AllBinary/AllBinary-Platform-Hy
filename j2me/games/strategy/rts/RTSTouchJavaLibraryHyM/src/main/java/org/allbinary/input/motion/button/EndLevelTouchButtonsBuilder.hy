; 
; AllBinary Open License Version 1 
; Copyright (c) 2007 AllBinary 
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
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.input.motion.button.TouchButtonsListBuilder [TouchButtonsListBuilder])
(defclass [java_inherited_overloads] EndLevelTouchButtonsBuilder [TouchButtonsListBuilder]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn getList [self]
    (import org.allbinary.input.motion.button.BasicTouchButtonsBuilder [BasicTouchButtonsBuilder])
    (import org.allbinary.input.motion.button.BuildingScrollTouchButtonsBuilder [BuildingScrollTouchButtonsBuilder])
    (import org.allbinary.input.motion.button.UpgradeDowngradeTouchButtonsBuilder [UpgradeDowngradeTouchButtonsBuilder])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (try
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
      (setv list_ (BasicArrayListD))
      (list_.addAllList (. (BasicTouchButtonsBuilder) (getList)))
      (list_.addAllList (. (BuildingScrollTouchButtonsBuilder) (getList)))
      (list_.addAllList (. (UpgradeDowngradeTouchButtonsBuilder) (getList)))
      (self.addList list_)
      (return list_)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e)
        (return (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))))
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil

