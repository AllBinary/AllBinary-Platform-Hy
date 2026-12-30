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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass BasicTouchButtonCellPositionFactory []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "TOP_RIGHT" (vars self))
      (setv self.TOP_RIGHT None))
    (when (not-in "TOP_LEFT" (vars self))
      (setv self.TOP_LEFT None))
    (when (not-in "SECOND_FROM_TOP_LEFT" (vars self))
      (setv self.SECOND_FROM_TOP_LEFT None))
    (when (not-in "SECOND_FROM_TOP_RIGHT" (vars self))
      (setv self.SECOND_FROM_TOP_RIGHT None))
    (when (not-in "TOP_SECOND_FROM_LEFT" (vars self))
      (setv self.TOP_SECOND_FROM_LEFT None))
    (when (not-in "TOP_SECOND_FROM_RIGHT" (vars self))
      (setv self.TOP_SECOND_FROM_RIGHT None))
    (when (not-in "BOTTOM_RIGHT" (vars self))
      (setv self.BOTTOM_RIGHT None))
    (when (not-in "BOTTOM_SECOND_FROM_RIGHT" (vars self))
      (setv self.BOTTOM_SECOND_FROM_RIGHT None))
    (when (not-in "SECOND_FROM_BOTTOM_RIGHT" (vars self))
      (setv self.SECOND_FROM_BOTTOM_RIGHT None))
    (when (not-in "THIRD_FROM_BOTTOM_RIGHT" (vars self))
      (setv self.THIRD_FROM_BOTTOM_RIGHT None))
    (when (not-in "FOURTH_FROM_BOTTOM_RIGHT" (vars self))
      (setv self.FOURTH_FROM_BOTTOM_RIGHT None))
    (when (not-in "SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT" (vars self))
      (setv self.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT None))
    (when (not-in "SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT" (vars self))
      (setv self.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT None))
    (when (not-in "SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT" (vars self))
      (setv self.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT None))
    (when (not-in "BOTTOM_THIRD_FROM_RIGHT" (vars self))
      (setv self.BOTTOM_THIRD_FROM_RIGHT None))
    (when (not-in "BOTTOM_FOURTH_FROM_RIGHT" (vars self))
      (setv self.BOTTOM_FOURTH_FROM_RIGHT None))
    (when (not-in "BOTTOM_SECOND_FROM_LEFT" (vars self))
      (setv self.BOTTOM_SECOND_FROM_LEFT None))
    (when (not-in "SECOND_FROM_BOTTOM_LEFT" (vars self))
      (setv self.SECOND_FROM_BOTTOM_LEFT None))
    (when (not-in "THIRD_FROM_BOTTOM_LEFT" (vars self))
      (setv self.THIRD_FROM_BOTTOM_LEFT None))
    (when (not-in "BOTTOM_LEFT" (vars self))
      (setv self.BOTTOM_LEFT None))
    (when (not-in "SECOND_FROM_BOTTOM_SECOND_FROM_LEFT" (vars self))
      (setv self.SECOND_FROM_BOTTOM_SECOND_FROM_LEFT None))
    None)
  (defn __init__ [self]
    (import org.allbinary.input.motion.button.TouchButtonLocationHelper [TouchButtonLocationHelper])
    (import org.allbinary.graphics.CellPositionFactory [CellPositionFactory])
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (setv touchButtonLocationHelper (TouchButtonLocationHelper))
    (setv cellPositionFactory (CellPositionFactory.getInstance))
    (cellPositionFactory.init (touchButtonLocationHelper.getTotalColumns) (touchButtonLocationHelper.getTotalRows))
    (setv self.TOP_LEFT (cellPositionFactory.getInstanceColRow 0 0))
    (setv self.TOP_RIGHT (cellPositionFactory.getInstanceColRow (- (touchButtonLocationHelper.getTotalColumns) 1) 0))
    (setv self.BOTTOM_LEFT (cellPositionFactory.getInstanceColRow 0 (- (touchButtonLocationHelper.getTotalRows) 1)))
    (setv self.BOTTOM_RIGHT (cellPositionFactory.getInstanceColRow (- (touchButtonLocationHelper.getTotalColumns) 1) (- (touchButtonLocationHelper.getTotalRows) 1)))
    (setv self.BOTTOM_SECOND_FROM_RIGHT (cellPositionFactory.getInstanceColRow (- (touchButtonLocationHelper.getTotalColumns) 2) (- (touchButtonLocationHelper.getTotalRows) 1)))
    (setv self.SECOND_FROM_BOTTOM_RIGHT (cellPositionFactory.getInstanceColRow (- (touchButtonLocationHelper.getTotalColumns) 1) (- (touchButtonLocationHelper.getTotalRows) 2)))
    (setv self.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT (cellPositionFactory.getInstanceColRow (- (touchButtonLocationHelper.getTotalColumns) 2) (- (touchButtonLocationHelper.getTotalRows) 2)))
    (setv self.BOTTOM_SECOND_FROM_LEFT (cellPositionFactory.getInstanceColRow 1 (- (touchButtonLocationHelper.getTotalRows) 1)))
    (setv self.SECOND_FROM_BOTTOM_LEFT (cellPositionFactory.getInstanceColRow 0 (- (touchButtonLocationHelper.getTotalRows) 2)))
    (setv self.SECOND_FROM_BOTTOM_SECOND_FROM_LEFT (cellPositionFactory.getInstanceColRow 1 (- (touchButtonLocationHelper.getTotalRows) 2)))
    (if (> (touchButtonLocationHelper.getTotalRows) 2)
      (do
        (setv self.SECOND_FROM_TOP_LEFT (cellPositionFactory.getInstanceColRow 0 1))
        (setv self.SECOND_FROM_TOP_RIGHT (cellPositionFactory.getInstanceColRow (- (touchButtonLocationHelper.getTotalColumns) 1) 1)))
      (do
        (setv self.SECOND_FROM_TOP_LEFT cellPositionFactory.NONE)
        (setv self.SECOND_FROM_TOP_RIGHT cellPositionFactory.NONE)))
    (if (>= (touchButtonLocationHelper.getTotalRows) 4)
      (do
        (setv self.THIRD_FROM_BOTTOM_RIGHT (cellPositionFactory.getInstanceColRow (- (touchButtonLocationHelper.getTotalColumns) 1) (- (touchButtonLocationHelper.getTotalRows) 3)))
        (setv self.FOURTH_FROM_BOTTOM_RIGHT (cellPositionFactory.getInstanceColRow (- (touchButtonLocationHelper.getTotalColumns) 1) (- (touchButtonLocationHelper.getTotalRows) 4)))
        (setv self.THIRD_FROM_BOTTOM_LEFT (cellPositionFactory.getInstanceColRow 0 (- (touchButtonLocationHelper.getTotalRows) 3))))
      (do
        (setv self.THIRD_FROM_BOTTOM_RIGHT cellPositionFactory.NONE)
        (setv self.FOURTH_FROM_BOTTOM_RIGHT cellPositionFactory.NONE)
        (setv self.THIRD_FROM_BOTTOM_LEFT cellPositionFactory.NONE)))
    (if (>= (touchButtonLocationHelper.getTotalColumns) 4)
      (do
        (setv self.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT (cellPositionFactory.getInstanceColRow (- (touchButtonLocationHelper.getTotalColumns) 3) (- (touchButtonLocationHelper.getTotalRows) 2)))
        (setv self.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT (cellPositionFactory.getInstanceColRow (- (touchButtonLocationHelper.getTotalColumns) 4) (- (touchButtonLocationHelper.getTotalRows) 2)))
        (setv self.BOTTOM_THIRD_FROM_RIGHT (cellPositionFactory.getInstanceColRow (- (touchButtonLocationHelper.getTotalColumns) 3) (- (touchButtonLocationHelper.getTotalRows) 1)))
        (setv self.BOTTOM_FOURTH_FROM_RIGHT (cellPositionFactory.getInstanceColRow (- (touchButtonLocationHelper.getTotalColumns) 4) (- (touchButtonLocationHelper.getTotalRows) 1)))
        (setv self.TOP_SECOND_FROM_LEFT (cellPositionFactory.getInstanceColRow 1 0))
        (setv self.TOP_SECOND_FROM_RIGHT (cellPositionFactory.getInstanceColRow (- (touchButtonLocationHelper.getTotalColumns) 2) 0)))
      (do
        (setv self.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT cellPositionFactory.NONE)
        (setv self.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT cellPositionFactory.NONE)
        (setv self.BOTTOM_THIRD_FROM_RIGHT cellPositionFactory.NONE)
        (setv self.BOTTOM_FOURTH_FROM_RIGHT cellPositionFactory.NONE)
        (setv self.TOP_SECOND_FROM_LEFT cellPositionFactory.NONE)
        (setv self.TOP_SECOND_FROM_RIGHT cellPositionFactory.NONE)))
    None))

; from org.allbinary.graphics.CellPosition import CellPosition
; from org.allbinary.graphics.CellPositionFactory import CellPositionFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings

