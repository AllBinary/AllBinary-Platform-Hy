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
; package org.allbinary.game.displayable
(import __future__ [annotations])
(import java.lang.JavaThread [JavaThread])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass RepaintBehavior []
  (setv #^ RepaintBehavior instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.NAME "RepaintBehavior")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return RepaintBehavior.instance))
  (defn repaint [self #^ Canvas canvas]
    (import javax.microedition.lcdui.Canvas [Canvas])
    None)
  (defn onChangeRepaint [self #^ Canvas canvas]
    (import org.allbinary.game.displayable.RepaintRunnable [RepaintRunnable])
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (setv features (Features.getInstance))
    (setv openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
    (if (features.isFeature openGLFeatureFactory.OPENGL)
      (. (DisplayInfoSingleton.getInstance) (process))
      (do
        (setv thread (JavaThread :target (. (RepaintRunnable canvas) run) :name self.NAME))
        (thread.start)))
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.thread.NullRunnable import NullRunnable
(defn _RepaintBehavior_instance []
  (return (RepaintBehavior)))

(lazy_static RepaintBehavior "instance" _RepaintBehavior_instance)

