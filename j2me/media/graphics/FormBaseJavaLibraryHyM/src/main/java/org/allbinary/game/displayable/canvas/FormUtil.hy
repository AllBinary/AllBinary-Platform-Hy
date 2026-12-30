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
; package org.allbinary.game.displayable.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FormUtil []
  (setv #^ FormUtil instance None)
  (defn [staticmethod] getInstance []
    (return FormUtil.instance))
  (defn createFormRectangle [self]
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (setv displayInfo (DisplayInfoSingleton.getInstance))
    (setv pointFactory (PointFactory.getInstance))
    (setv rectangle (Rectangle (pointFactory.createXY 30 10) (- (displayInfo.getLastWidth) 30) (- (displayInfo.getLastHeight) 35)))
    (return rectangle)))

; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
(defn _FormUtil_instance []
  (return (FormUtil)))

(lazy_static FormUtil "instance" _FormUtil_instance)

