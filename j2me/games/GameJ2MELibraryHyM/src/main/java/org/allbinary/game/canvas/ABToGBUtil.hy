; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.game.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ABToGBUtil []
  (setv #^ ABToGBUtil instance None)
  (defn _init_fields [self]
    (import javax.microedition.lcdui.NullCanvas [NullCanvas])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (setv self.abCanvas NullCanvas.NULL_CANVAS)
    (setv self.allBinaryGameLayerManager (AllBinaryGameLayerManager.getNullInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ABToGBUtil.instance)))

; from javax.microedition.lcdui.Canvas import Canvas
; from javax.microedition.lcdui.NullCanvas import NullCanvas
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
(defn _ABToGBUtil_instance []
  (return (ABToGBUtil)))

(lazy_static ABToGBUtil "instance" _ABToGBUtil_instance)

