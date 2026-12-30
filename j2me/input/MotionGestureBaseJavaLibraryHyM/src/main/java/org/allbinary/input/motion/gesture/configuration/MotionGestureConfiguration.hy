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
; package org.allbinary.input.motion.gesture.configuration
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass MotionGestureConfiguration []
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.diagonalMotionGestureAllowed True)
    (setv self.diagonalTolerance 7)
    (setv self.minimumMotionGesture 9)
    (setv self.button (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.color (. (BasicColorFactory.getInstance) BLUE))
    (setv self.executingActions True)
    (setv self.mouseButtonMask 0)
    (setv self.activeCommands (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn addMotionGestureAction [self #^ BasicArrayList list_ #^ CompleteMotionGestureInputEvent commandAction]
    (import org.allbinary.game.input.CompleteMotionGestureInputEvent [CompleteMotionGestureInputEvent])
    (import org.allbinary.input.motion.gesture.MotionGestureToMotionGestureActionAssociation [MotionGestureToMotionGestureActionAssociation])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (self.activeCommands.add (MotionGestureToMotionGestureActionAssociation list_ commandAction))
    None)
  (defn clearMotionGestureAction [self]
    (self.activeCommands.clear)
    None)
  (defn getAssociateCommandActionsList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.activeCommands))
  (defn isDiagonalMotionGestureAllowed [self]
    (return self.diagonalMotionGestureAllowed))
  (defn isExecutingActionsAllowed [self]
    (return self.executingActions))
  (defn setExecutingActionsAllowed [self #^ bool executingActionAllowed]
    (setv self.executingActions executingActionAllowed)
    None)
  (defn setDiagonalMotionGestureAllowed [self #^ bool diagonalMotionGestureAllowed]
    (setv self.diagonalMotionGestureAllowed diagonalMotionGestureAllowed)
    None)
  (defn getDiagonalTolerance [self]
    (return self.diagonalTolerance))
  (defn setDiagonalTolerance [self #^ int diagonalTolerance]
    (setv self.diagonalTolerance diagonalTolerance)
    None)
  (defn getMinimumMotionGesture [self]
    (return self.minimumMotionGesture))
  (defn setMinimumMotionGesture [self #^ int minimumMotionGesture]
    (setv self.minimumMotionGesture minimumMotionGesture)
    None)
  (defn getButton [self]
    (return self.button))
  (defn setButton [self #^ str button]
    (setv self.button button)
    None)
  (defn getColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.color))
  (defn setColor [self #^ BasicColor color]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv self.color color)
    None)
  (defn getMouseButtonMask [self]
    (return self.mouseButtonMask))
  (defn setMouseButtonMask [self #^ int mouseButtonMask]
    (setv self.mouseButtonMask mouseButtonMask)
    None))

; from org.allbinary.game.input.CompleteMotionGestureInputEvent import CompleteMotionGestureInputEvent
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.input.motion.gesture.MotionGestureToMotionGestureActionAssociation import MotionGestureToMotionGestureActionAssociation
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

