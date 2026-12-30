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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.displayable.canvas.GameRunnable [GameRunnable])
(defclass [java_inherited_overloads] GameCanvasPauseRunnable [GameRunnable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "allBinaryGameCanvas" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "allBinaryGameCanvas" (vars self))
      (setv self.allBinaryGameCanvas None))
    None)
  (defn __init__ [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.allBinaryGameCanvas allBinaryGameCanvas)
    None)
  (defn run [self]
    None)
  (defn processLoopSleep [self]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv features (Features.getInstance))
      (setv isOpenGL (features.isDefault (. (OpenGLFeatureFactory.getInstance) OPENGL)))
      (when isOpenGL
        (self.allBinaryGameCanvas.processSleep))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.RUN e)))
    None))

; from org.allbinary.AndroidUtil import AndroidUtil
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.graphics.opengles.OpenGLFeatureFactory import OpenGLFeatureFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings

