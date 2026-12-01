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
; package org.allbinary.thread
(import __future__ [annotations])
(import java.lang.JavaThread [JavaThread])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ThreadFactoryUtil []
  (setv #^ ThreadFactoryUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ThreadFactoryUtil.instance))
  (defn getInstanceGameCanvasRunnable [self runnable]
    (import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface [GameCanvasRunnableInterface])
    (return (self.getInstanceType runnable (runnable.getType))))
  (defn getInstanceForRunnable [self runnable]
    (return (self.getInstanceType runnable (runnable.getType))))
  (defn getInstanceType [self runnable type_]
    (import org.allbinary.thread.PrimaryThreadPool [PrimaryThreadPool])
    (import org.allbinary.thread.PrimaryThreadPool [PrimaryThreadPool])
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.canvas.RunnableCanvas [RunnableCanvas])
    (import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas [AllBinaryGameCanvas])
    (import org.allbinary.game.displayable.canvas.DemoCanvas [DemoCanvas])
    (import org.allbinary.game.displayable.canvas.RunnableCanvasSingleThreadStartRunnable [RunnableCanvasSingleThreadStartRunnable])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (when (java_predicate J2MEUtil "isHTML")
      (if (or (= type_ DemoCanvas.TYPE) (= type_ AllBinaryGameCanvas.TYPE))
        (do
          (setv demoGameSingleThreadStartRunnable (RunnableCanvasSingleThreadStartRunnable runnable))
          (PreLogUtil.put (str (. (StringMaker) (append "Using Pseudo Thread for DemoCanvas/AllBinaryGameCanvas under PlayN/HTML5: ") (append (. (StringUtil.getInstance) (toString runnable))))) self commonStrings.CONSTRUCTOR)
          (setv primaryThreadPool (PrimaryThreadPool.getInstance))
          (primaryThreadPool.runTask demoGameSingleThreadStartRunnable))
        (do
          (PreLogUtil.put (str (. (StringMaker) (append "Using Pseudo Thread for Runnable under PlayN/HTML5: ") (append (. (StringUtil.getInstance) (toString runnable))))) self commonStrings.CONSTRUCTOR)
          (setv primaryThreadPool (PrimaryThreadPool.getInstance))
          (primaryThreadPool.runTask runnable))))
    (setv thread (JavaThread :target runnable.run :name (str runnable)))
    (self.logUtil.putF (str thread) self commonStrings.CONSTRUCTOR)
    (return thread))
  (defn start [self thread]
    (thread.start)
    None))

; from org.allbinary.J2MEUtil import J2MEUtil
; from org.allbinary.canvas.RunnableCanvas import RunnableCanvas
; from org.allbinary.game.displayable.canvas.AllBinaryGameCanvas import AllBinaryGameCanvas
; from org.allbinary.game.displayable.canvas.DemoCanvas import DemoCanvas
; from org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface import GameCanvasRunnableInterface
; from org.allbinary.game.displayable.canvas.RunnableCanvasSingleThreadStartRunnable import RunnableCanvasSingleThreadStartRunnable
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _ThreadFactoryUtil_instance []
  (return (ThreadFactoryUtil)))

(lazy_static ThreadFactoryUtil "instance" _ThreadFactoryUtil_instance)

