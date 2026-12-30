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
(import org.allbinary.input.motion.button.BaseTouchInput [BaseTouchInput])
(defclass [java_inherited_overloads] PreGameScrollSelectionTouchButtonsBuilder [BaseTouchInput]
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
    (import org.allbinary.input.motion.button.TouchButtonLocationHelper [TouchButtonLocationHelper])
    (import org.allbinary.input.motion.button.CommonButtons [CommonButtons])
    (import org.allbinary.input.motion.button.BasicTouchButtonCellPositionFactory [BasicTouchButtonCellPositionFactory])
    (import org.allbinary.input.motion.button.TouchButton [TouchButton])
    (import org.allbinary.input.motion.button.BasicTouchInputFactory [BasicTouchInputFactory])
    (import org.allbinary.input.motion.button.TouchButtonStrafeLeftResource [TouchButtonStrafeLeftResource])
    (import org.allbinary.input.motion.button.TouchButton [TouchButton])
    (import org.allbinary.input.motion.button.BasicTouchInputFactory [BasicTouchInputFactory])
    (import org.allbinary.input.motion.button.TouchButtonStrafeRightResource [TouchButtonStrafeRightResource])
    (import org.allbinary.input.motion.button.TouchButton [TouchButton])
    (import org.allbinary.input.motion.button.BasicTouchInputFactory [BasicTouchInputFactory])
    (import org.allbinary.input.motion.button.TouchButtonStartResource [TouchButtonStartResource])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (try
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.GET_LIST)
      (setv list_ (BasicArrayListD))
      (setv touchButtonLocationHelper (TouchButtonLocationHelper))
      (setv commonButtons (CommonButtons.getInstance))
      (setv basicTouchButtonCellPositionFactory (BasicTouchButtonCellPositionFactory))
      (setv LEFT (TouchButton.createButton (. (BasicTouchInputFactory.getInstance) LEFT) (TouchButtonStrafeLeftResource.getInstance) commonButtons.NORMAL_BUTTON basicTouchButtonCellPositionFactory.TOP_LEFT (touchButtonLocationHelper.getColumnsRemainderHalf) (touchButtonLocationHelper.getRowsRemainderHalf)))
      (setv RIGHT (TouchButton.createButton (. (BasicTouchInputFactory.getInstance) RIGHT) (TouchButtonStrafeRightResource.getInstance) commonButtons.NORMAL_BUTTON basicTouchButtonCellPositionFactory.TOP_RIGHT (touchButtonLocationHelper.getColumnsRemainderHalf) (touchButtonLocationHelper.getRowsRemainderHalf)))
      (setv START (TouchButton.createButton (. (BasicTouchInputFactory.getInstance) SPECIAL_BUTTON_FIVE) (TouchButtonStartResource.getInstance) commonButtons.NORMAL_BUTTON basicTouchButtonCellPositionFactory.BOTTOM_RIGHT (touchButtonLocationHelper.getColumnsRemainderHalf) (touchButtonLocationHelper.getRowsRemainderHalf)))
      (list_.add LEFT)
      (list_.add RIGHT)
      (list_.add START)
      (return list_)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.GET_LIST e)
        (return (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))))
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil

