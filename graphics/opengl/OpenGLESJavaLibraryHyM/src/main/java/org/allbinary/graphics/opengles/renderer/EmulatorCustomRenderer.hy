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
; package org.allbinary.graphics.opengles.renderer
(import __future__ [annotations])
(import time)
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(defclass EmulatorCustomRenderer []
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.renderStrings (RendererStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn onSurfaceCreated [self #^ GL10 gl #^ EGLConfig eglConfig]
    (import javax.microedition.khronos.egl.EGLConfig [EGLConfig])
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import org.allbinary.emulator.InitEmulatorFactory [InitEmulatorFactory])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (self.logUtil.putF self.commonStrings.START self self.renderStrings.ON_SURFACE_CREATED)
    (setv initEmulatorFactory (InitEmulatorFactory.getInstance))
    (when (not (java_predicate initEmulatorFactory "isInitEmulator"))
      (try
        (setv WAIT_FOR_EMULATOR "Waiting on Emulator Initialization")
        (while (not (java_predicate initEmulatorFactory "isInitEmulator"))
          (PreLogUtil.put WAIT_FOR_EMULATOR self self.renderStrings.ON_SURFACE_CREATED)
          (time.sleep (/ 180 1000)))
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self self.renderStrings.ON_SURFACE_CREATED e))))
    None))

; from javax.microedition.khronos.egl.EGLConfig import EGLConfig
; from javax.microedition.khronos.opengles.GL10 import GL10
; from org.allbinary.emulator.InitEmulatorFactory import InitEmulatorFactory
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
(import org.allbinary.graphics.opengles.renderer.RendererStrings [RendererStrings])

