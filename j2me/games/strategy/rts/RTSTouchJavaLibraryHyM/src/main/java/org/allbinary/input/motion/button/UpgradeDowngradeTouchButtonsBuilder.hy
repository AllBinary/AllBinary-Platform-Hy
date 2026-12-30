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
(defclass [java_inherited_overloads] UpgradeDowngradeTouchButtonsBuilder [BaseTouchInput]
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
    (import org.allbinary.input.motion.button.BasicTouchButtonCellPositionFactory [BasicTouchButtonCellPositionFactory])
    (import org.allbinary.input.motion.button.CommonButtons [CommonButtons])
    (import org.allbinary.input.motion.button.TouchButton [TouchButton])
    (import org.allbinary.input.motion.button.BasicTouchInputFactory [BasicTouchInputFactory])
    (import org.allbinary.input.motion.button.TouchButton [TouchButton])
    (import org.allbinary.input.motion.button.BasicTouchInputFactory [BasicTouchInputFactory])
    (import org.allbinary.game.input.resource.TouchButtonDowngradeResource [TouchButtonDowngradeResource])
    (import org.allbinary.game.input.resource.TouchButtonUpgradeResource [TouchButtonUpgradeResource])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (import org.allbinary.graphics.CellPositionFactory [CellPositionFactory])
    (try
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
      (setv list_ (BasicArrayListD))
      (setv touchButtonLocationHelper (TouchButtonLocationHelper))
      (setv cellPositionFactory (CellPositionFactory.getInstance))
      (setv basicTouchButtonCellPositionFactory (BasicTouchButtonCellPositionFactory))
      (when (and (!= basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_LEFT cellPositionFactory.NONE) (!= basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_RIGHT cellPositionFactory.NONE))
        (setv commonButtons (CommonButtons.getInstance))
        (setv UP (TouchButton.createButton (. (BasicTouchInputFactory.getInstance) SPECIAL_BUTTON_TWO) (TouchButtonUpgradeResource.getInstance) commonButtons.NORMAL_BUTTON basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_LEFT (touchButtonLocationHelper.getColumnsRemainderHalf) (touchButtonLocationHelper.getRowsRemainderHalf)))
        (setv DOWN (TouchButton.createButton (. (BasicTouchInputFactory.getInstance) SPECIAL_BUTTON_ONE) (TouchButtonDowngradeResource.getInstance) commonButtons.NORMAL_BUTTON basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_RIGHT (touchButtonLocationHelper.getColumnsRemainderHalf) (touchButtonLocationHelper.getRowsRemainderHalf)))
        (list_.add UP)
        (list_.add DOWN))
      (return list_)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e)
        (return (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))))
    None))

; from org.allbinary.game.input.resource.TouchButtonDowngradeResource import TouchButtonDowngradeResource
; from org.allbinary.game.input.resource.TouchButtonUpgradeResource import TouchButtonUpgradeResource
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.graphics.CellPositionFactory import CellPositionFactory

