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
; package org.allbinary.graphics.opengles
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CurrentDisplayableFactory []
  (setv #^ CurrentDisplayableFactory instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.game.displayable.canvas.NullDisplayable [NullDisplayable])
    (import org.allbinary.game.displayable.canvas.NullWaitGameRunnable [NullWaitGameRunnable])
    (import org.allbinary.graphics.displayable.CanvasStrings [CanvasStrings])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.canvasStrings (CanvasStrings.getInstance))
    (setv self.stringUtil (StringUtil.getInstance))
    (setv self.SET_DISPLAYABLE "setDisplayable")
    (setv self.SET_RUNNABLE "setRunnable")
    (setv self.CLEAR_RUNNABLE "clearRunnable")
    (setv self.SET_USED_RUNNABLE "setUsedRunnable")
    (setv self.RUNNABLE "Runnable: ")
    (setv self.RUNNABLE_WAS_ALREADY_IN_USE "Runnable was already in use: ")
    (setv self.DEFAULT_CHILD_NAME_LIST (BasicArrayListD))
    (setv self.displayable (NullDisplayable.getInstance))
    (setv self.openGlReadydisplayable (NullDisplayable.getInstance))
    (setv self.runnable (NullWaitGameRunnable.getInstance))
    (setv self.usedRunnable (NullWaitGameRunnable.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return CurrentDisplayableFactory.instance))
  (defn __init__ [self]
    (import org.allbinary.game.displayable.canvas.GameInputMappingCanvas [GameInputMappingCanvas])
    (import org.allbinary.game.displayable.canvas.GameInputMappingInstructionsCanvas [GameInputMappingInstructionsCanvas])
    (import org.allbinary.game.score.displayable.HighScoresCanvas [HighScoresCanvas])
    (__class__._init_fields self)
    (self.DEFAULT_CHILD_NAME_LIST.add self.canvasStrings.ABOUT)
    (self.DEFAULT_CHILD_NAME_LIST.add self.canvasStrings.OPTIONS)
    (self.DEFAULT_CHILD_NAME_LIST.add GameInputMappingCanvas.NAME)
    (self.DEFAULT_CHILD_NAME_LIST.add GameInputMappingInstructionsCanvas.NAME)
    (self.DEFAULT_CHILD_NAME_LIST.add HighScoresCanvas.NAME)
    None)
  (defn setMyCanvas [self #^ MyCanvas displayable]
    (import org.allbinary.graphics.displayable.MyCanvas [MyCanvas])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (when (isinstance self.displayable MyCanvas)
      (when (displayable.hasChild self.displayable)
        (PreLogUtil.put (str (. (StringMaker) (append "Child Displayable is already set for: ") (append (self.stringUtil.toString displayable)))) self self.SET_DISPLAYABLE)
        (return)))
    (self.setDisplayable displayable)
    None)
  (defn setDisplayable [self #^ Displayable displayable]
    (import javax.microedition.lcdui.Displayable [Displayable])
    (setv self.displayable displayable)
    (self.setOpenGlReadydisplayable displayable)
    None)
  (defn setOpenGlReadydisplayable [self #^ Displayable openGlReadydisplayable]
    (import javax.microedition.lcdui.Displayable [Displayable])
    (setv self.openGlReadydisplayable openGlReadydisplayable)
    (self.update)
    None)
  (defn getOpenGlReadydisplayable [self]
    (import javax.microedition.lcdui.Displayable [Displayable])
    (return self.openGlReadydisplayable))
  (defn setRunnable [self #^ GameRunnable runnable]
    (import org.allbinary.game.displayable.canvas.GameRunnable [GameRunnable])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (PreLogUtil.put (str (. (StringMaker) (append self.RUNNABLE) (append (self.stringUtil.toString runnable)))) self self.SET_RUNNABLE)
    (setv self.runnable runnable)
    (if (is-not self.usedRunnable self.runnable)
      (self.update)
      (PreLogUtil.put (str (. (StringMaker) (append self.RUNNABLE_WAS_ALREADY_IN_USE) (append (self.stringUtil.toString runnable)))) self self.SET_RUNNABLE))
    None)
  (defn clearRunnable [self]
    (import org.allbinary.game.displayable.canvas.NullWaitGameRunnable [NullWaitGameRunnable])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.thread.NullRunnable [NullRunnable])
    (PreLogUtil.put (str (. (StringMaker) (append self.RUNNABLE) (append (self.stringUtil.toString (NullRunnable.getInstance))))) self self.CLEAR_RUNNABLE)
    (self.setUsedRunnable (NullWaitGameRunnable.getInstance))
    None)
  (defn update [self]
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.graphics.opengles.OpenGLFeatureFactory [OpenGLFeatureFactory])
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas [AllBinaryGameCanvas])
    (import org.allbinary.game.displayable.canvas.DemoCanvas [DemoCanvas])
    (import org.allbinary.game.displayable.canvas.NullWaitGameRunnable [NullWaitGameRunnable])
    (import org.allbinary.game.layer.SWTUtil [SWTUtil])
    (import org.allbinary.graphics.GraphicsStrings [GraphicsStrings])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.thread.NullRunnable [NullRunnable])
    (with [(java_monitor self)]
      (setv commonSeps (CommonSeps.getInstance))
      (setv features (Features.getInstance))
      (setv stringMaker (StringMaker))
      (stringMaker.append (self.stringUtil.toString self.openGlReadydisplayable))
      (cond
        (and SWTUtil.isSWT (not (features.isDefault (. (OpenGLFeatureFactory.getInstance) OPENGL))))
          (do
            (PreLogUtil.put (str (. (stringMaker.append commonSeps.SPACE) (append SWTUtil.SWT) (append commonSeps.SPACE) (append self.RUNNABLE) (append (self.stringUtil.toString (NullRunnable.getInstance))))) self self.commonStrings.UPDATE)
            (self.setUsedRunnable (NullWaitGameRunnable.getInstance)))
        (java_predicate J2MEUtil "isHTML")
          (do
            (PreLogUtil.put (str (. (stringMaker.append commonSeps.SPACE) (append (. (GraphicsStrings.getInstance) HTML)) (append commonSeps.SPACE) (append self.RUNNABLE) (append (self.stringUtil.toString self.runnable)))) self self.commonStrings.UPDATE)
            (self.setUsedRunnable self.runnable))
        (or (isinstance self.openGlReadydisplayable DemoCanvas) (isinstance self.openGlReadydisplayable AllBinaryGameCanvas) (features.isDefault (. (OpenGLFeatureFactory.getInstance) OPENGL)))
          (do
            (PreLogUtil.put (str (. (stringMaker.append commonSeps.SPACE) (append (str (. (OpenGLFeatureFactory.getInstance) OPENGL))) (append commonSeps.SPACE) (append self.RUNNABLE) (append (self.stringUtil.toString self.runnable)))) self self.commonStrings.UPDATE)
            (self.setUsedRunnable self.runnable))
        True
          (do
            (PreLogUtil.put (str (. (stringMaker.append self.RUNNABLE) (append (self.stringUtil.toString (NullRunnable.getInstance))))) self self.commonStrings.UPDATE)
            (self.setUsedRunnable (NullWaitGameRunnable.getInstance)))))
    None)
  (defn getDisplayable [self]
    (import javax.microedition.lcdui.Displayable [Displayable])
    (return self.displayable))
  (defn getUsedRunnable [self]
    (import org.allbinary.game.displayable.canvas.GameRunnable [GameRunnable])
    (return self.usedRunnable))
  (defn setUsedRunnable [self #^ GameRunnable usedRunnable]
    (import org.allbinary.game.displayable.canvas.GameRunnable [GameRunnable])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (PreLogUtil.put (str (. (StringMaker) (append self.RUNNABLE) (append (self.stringUtil.toString self.runnable)) (append (. (CommonSeps.getInstance) COLON_SEP)) (append (self.stringUtil.toString usedRunnable)))) self self.SET_USED_RUNNABLE)
    (setv self.usedRunnable usedRunnable)
    None))

; from javax.microedition.lcdui.Displayable import Displayable
; from org.allbinary.J2MEUtil import J2MEUtil
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.displayable.canvas.AllBinaryGameCanvas import AllBinaryGameCanvas
; from org.allbinary.game.displayable.canvas.DemoCanvas import DemoCanvas
; from org.allbinary.game.displayable.canvas.GameInputMappingCanvas import GameInputMappingCanvas
; from org.allbinary.game.displayable.canvas.GameInputMappingInstructionsCanvas import GameInputMappingInstructionsCanvas
; from org.allbinary.game.displayable.canvas.GameRunnable import GameRunnable
; from org.allbinary.game.displayable.canvas.NullDisplayable import NullDisplayable
; from org.allbinary.game.displayable.canvas.NullWaitGameRunnable import NullWaitGameRunnable
; from org.allbinary.game.layer.SWTUtil import SWTUtil
; from org.allbinary.game.score.displayable.HighScoresCanvas import HighScoresCanvas
; from org.allbinary.graphics.GraphicsStrings import GraphicsStrings
; from org.allbinary.graphics.displayable.CanvasStrings import CanvasStrings
; from org.allbinary.graphics.displayable.MyCanvas import MyCanvas
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.thread.NullRunnable import NullRunnable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _CurrentDisplayableFactory_instance []
  (return (CurrentDisplayableFactory)))

(lazy_static CurrentDisplayableFactory "instance" _CurrentDisplayableFactory_instance)

