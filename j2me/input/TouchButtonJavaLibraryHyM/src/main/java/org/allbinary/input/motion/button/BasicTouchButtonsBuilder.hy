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
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.input.motion.button.BaseTouchInput [BaseTouchInput])
(defclass [java_inherited_overloads] BasicTouchButtonsBuilder [BaseTouchInput]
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
    (import org.allbinary.input.motion.button.CommonButtons [CommonButtons])
    (import org.allbinary.input.motion.button.TouchButtonLocationHelper [TouchButtonLocationHelper])
    (import org.allbinary.input.motion.button.BasicTouchButtonCellPositionFactory [BasicTouchButtonCellPositionFactory])
    (import org.allbinary.input.motion.button.TouchButton [TouchButton])
    (import org.allbinary.input.motion.button.BasicTouchInputFactory [BasicTouchInputFactory])
    (import org.allbinary.input.motion.button.TouchButtonUpResource [TouchButtonUpResource])
    (import org.allbinary.input.motion.button.TouchButton [TouchButton])
    (import org.allbinary.input.motion.button.BasicTouchInputFactory [BasicTouchInputFactory])
    (import org.allbinary.input.motion.button.TouchButtonDownResource [TouchButtonDownResource])
    (import org.allbinary.input.motion.button.TouchButton [TouchButton])
    (import org.allbinary.input.motion.button.BasicTouchInputFactory [BasicTouchInputFactory])
    (import org.allbinary.input.motion.button.TouchButtonTurnLeftResource [TouchButtonTurnLeftResource])
    (import org.allbinary.input.motion.button.TouchButton [TouchButton])
    (import org.allbinary.input.motion.button.BasicTouchInputFactory [BasicTouchInputFactory])
    (import org.allbinary.input.motion.button.TouchButtonTurnRightResource [TouchButtonTurnRightResource])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (try
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
      (setv list_ (BasicArrayListD))
      (setv commonButtons (CommonButtons.getInstance))
      (setv touchButtonLocationHelper (TouchButtonLocationHelper))
      (setv basicTouchButtonCellPositionFactory (BasicTouchButtonCellPositionFactory))
      (setv UP (TouchButton.createButton (. (BasicTouchInputFactory.getInstance) UP) (TouchButtonUpResource.getInstance) commonButtons.NORMAL_BUTTON basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_LEFT (touchButtonLocationHelper.getColumnsRemainderHalf) (touchButtonLocationHelper.getRowsRemainderHalf)))
      (setv DOWN (TouchButton.createButton (. (BasicTouchInputFactory.getInstance) DOWN) (TouchButtonDownResource.getInstance) commonButtons.NORMAL_BUTTON basicTouchButtonCellPositionFactory.BOTTOM_LEFT (touchButtonLocationHelper.getColumnsRemainderHalf) (touchButtonLocationHelper.getRowsRemainderHalf)))
      (setv LEFT (TouchButton.createButton (. (BasicTouchInputFactory.getInstance) SPECIAL_BUTTON_FOUR) (TouchButtonTurnLeftResource.getInstance) commonButtons.NORMAL_BUTTON basicTouchButtonCellPositionFactory.BOTTOM_SECOND_FROM_RIGHT (touchButtonLocationHelper.getColumnsRemainderHalf) (touchButtonLocationHelper.getRowsRemainderHalf)))
      (setv RIGHT (TouchButton.createButton (. (BasicTouchInputFactory.getInstance) SPECIAL_BUTTON_THREE) (TouchButtonTurnRightResource.getInstance) commonButtons.NORMAL_BUTTON basicTouchButtonCellPositionFactory.BOTTOM_RIGHT (touchButtonLocationHelper.getColumnsRemainderHalf) (touchButtonLocationHelper.getRowsRemainderHalf)))
      (list_.add UP)
      (list_.add LEFT)
      (list_.add RIGHT)
      (list_.add DOWN)
      (return list_)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.GET_LIST e)
        (return (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))))
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil

