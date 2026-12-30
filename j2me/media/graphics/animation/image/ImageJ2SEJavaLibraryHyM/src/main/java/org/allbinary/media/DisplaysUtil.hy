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
; package org.allbinary.media
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass DisplaysUtil []
  (setv #^ DisplaysUtil instance None)
  (defn [staticmethod] getInstance []
    (return DisplaysUtil.instance))
  (defn getPrimaryScreenSize [self]
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (setv dimension (. (Toolkit.getDefaultToolkit) (getScreenSize)))
    (return (Rectangle (. (PointFactory.getInstance) ZERO_ZERO) dimension.width dimension.height)))
  (defn getScreenSizesAsRectangleArray [self]
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (setv graphicsEnvironment (GraphicsEnvironment.getLocalGraphicsEnvironment))
    (setv graphicsDeviceArray (graphicsEnvironment.getScreenDevices))
    (setv graphicsDevice None)
    (setv displayMode None)
    (setv rectangle None)
    (setv size (len graphicsDeviceArray))
    (setv rectangleArray (* [None] size))
    (for [index (range 0 size)]
      (setv graphicsDevice (get graphicsDeviceArray index))
      (setv displayMode (graphicsDevice.getDisplayMode))
      (setv rectangle (Rectangle (. (PointFactory.getInstance) ZERO_ZERO) (displayMode.getWidth) (displayMode.getHeight)))
      (setv (get rectangleArray index) rectangle))
    (return rectangleArray)))

; from java.awt.Dimension import Dimension
; from java.awt.DisplayMode import DisplayMode
; from java.awt.GraphicsDevice import GraphicsDevice
; from java.awt.GraphicsEnvironment import GraphicsEnvironment
; from java.awt.Toolkit import Toolkit
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.Rectangle import Rectangle
(defn _DisplaysUtil_instance []
  (return (DisplaysUtil)))

(lazy_static DisplaysUtil "instance" _DisplaysUtil_instance)

