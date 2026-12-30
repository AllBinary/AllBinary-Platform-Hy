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
; package org.allbinary.graphics.displayable
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CanvasStrings []
  (setv #^ CanvasStrings instance None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv self.CONSTRUCTOR "MyCanvas::MyCanvas")
    (setv self.PAUSE "MyCanvas::pause")
    (setv self.UN_PAUSE "MyCanvas::unPause")
    (setv self.SET_FULL_SCREEN_MODE "setFullScreenMode")
    (setv self.SIZE_CHANGED "sizeChanged")
    (setv self.SCALED_IMAGES "scaledImages")
    (setv self.PAINT "paint")
    (setv self.ON_DISPLAY_CHANGE_EVENT "onDisplayChangeEvent")
    (setv self.UPDATE_MEASUREMENT "updateMeasurement")
    (setv self.FD_WIDTH " font/display width: ")
    (setv self.FD_HEIGHT " font/display height: ")
    (setv self.EMPTY_CHILD_NAME_LIST (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))
    (setv self.ABOUT "About")
    (setv self.OPTIONS "Options")
    (setv self.FONT_ATLAS "/font.png")
    (setv self.OBJ_MODEL "_obj")
    (setv self.MD2_MODEL "_md2")
    (setv self._PNG ".png")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return CanvasStrings.instance)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
(defn _CanvasStrings_instance []
  (return (CanvasStrings)))

(lazy_static CanvasStrings "instance" _CanvasStrings_instance)

