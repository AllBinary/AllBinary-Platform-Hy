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
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.layer.AllBinaryGameLayer [AllBinaryGameLayer])
(import org.allbinary.game.input.GameInputInterface [GameInputInterface])
(defclass [java_inherited_overloads] TestingInputSingleton [#* (java_bases AllBinaryGameLayer GameInputInterface)]
  (setv #^ TestingInputSingleton instance None)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "lockObject" None))
    (. (vars self) (setdefault "inputProcessorArray" None))
    (. (vars self) (setdefault "testInputPaintable" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (setv self.inputProcessorArray (* [None] (. (InputFactory.getInstance) MAX)))
    (setv self.testInputPaintable (NullPaintable.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return TestingInputSingleton.instance))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.GameInputProcessorUtil [GameInputProcessorUtil])
    (import org.allbinary.graphics.RectangleFactory [RectangleFactory])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.view.ViewPosition [ViewPosition])
    (. (super) (__init__ (. (StringUtil.getInstance) EMPTY_STRING) RectangleFactory.SINGLETON (ViewPosition.getInstanceD)))
    (__class__._init_fields self)
    (GameInputProcessorUtil.init self.inputProcessorArray)
    None)
  (defn initInputProcessors [self]
    None)
  (defn initInputProcessorsForTestInput [self #^ TestInputInterface aTestInputInterface]
    (import org.allbinary.game.input.GameInputProcessor [GameInputProcessor])
    (import org.allbinary.game.input.GameInputProcessor [GameInputProcessor])
    (import org.allbinary.game.input.GameInputProcessor [GameInputProcessor])
    (import org.allbinary.game.input.GameInputProcessor [GameInputProcessor])
    (import org.allbinary.game.input.GameInputProcessor [GameInputProcessor])
    (import org.allbinary.game.input.GameInputProcessor [GameInputProcessor])
    (import org.allbinary.game.input.GameInputProcessorUtil [GameInputProcessorUtil])
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (setv testInputInterface aTestInputInterface)
    (setv self.testInputPaintable testInputInterface)
    (setv _java_listener_owner self)
    (defclass _JavaListenerN66481 [GameInputProcessor]
      (defn processEvent [self #^ AllBinaryLayerManager allbinaryLayerManager #^ GameKeyEvent gameKeyEvent]
        (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
        (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
        (testInputInterface.up)
        None))
    (self.inputProcessorArray.__setitem__ Canvas.UP (_JavaListenerN66481))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN66629 [GameInputProcessor]
      (defn processEvent [self #^ AllBinaryLayerManager allbinaryLayerManager #^ GameKeyEvent gameKeyEvent]
        (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
        (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
        (testInputInterface.down)
        None))
    (self.inputProcessorArray.__setitem__ Canvas.DOWN (_JavaListenerN66629))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN66777 [GameInputProcessor]
      (defn processEvent [self #^ AllBinaryLayerManager allbinaryLayerManager #^ GameKeyEvent gameKeyEvent]
        (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
        (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
        (testInputInterface.left)
        None))
    (self.inputProcessorArray.__setitem__ Canvas.LEFT (_JavaListenerN66777))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN66925 [GameInputProcessor]
      (defn processEvent [self #^ AllBinaryLayerManager allbinaryLayerManager #^ GameKeyEvent gameKeyEvent]
        (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
        (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
        (testInputInterface.right)
        None))
    (self.inputProcessorArray.__setitem__ Canvas.RIGHT (_JavaListenerN66925))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN67073 [GameInputProcessor]
      (defn processEvent [self #^ AllBinaryLayerManager allbinaryLayerManager #^ GameKeyEvent gameKeyEvent]
        (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
        (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
        (testInputInterface.strafeLeft)
        None))
    (self.inputProcessorArray.__setitem__ Canvas.KEY_NUM7 (_JavaListenerN67073))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN67221 [GameInputProcessor]
      (defn processEvent [self #^ AllBinaryLayerManager allbinaryLayerManager #^ GameKeyEvent gameKeyEvent]
        (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
        (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
        (testInputInterface.strafeRight)
        None))
    (self.inputProcessorArray.__setitem__ Canvas.KEY_NUM9 (_JavaListenerN67221))
    (GameInputProcessorUtil.init self.inputProcessorArray)
    None)
  (defn processInputList [self #^ AllBinaryLayerManager allbinaryLayerManager #^ BasicArrayList list_]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (with [(java_monitor self.lockObject)]
      (setv key 0)
      (setv gameKeyEvent None)
      (setv size (list_.size))
      (for [index (range 0 size)]
        (setv gameKeyEvent (get list_.objectArray index))
        (setv key (gameKeyEvent.getKey))
        (. (get self.inputProcessorArray key) (processEvent allbinaryLayerManager GameKeyEvent.NONE))))
    None)
  (defn processInput [self #^ AllBinaryLayerManager allbinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (with [(java_monitor self.lockObject)]
      (self.processInputList allbinaryLayerManager (self.getGameKeyEventList))
      (. (self.getGameKeyEventList) (clear)))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.testInputPaintable.paint graphics)
    None)
  (defn implmentsGameInputInterface [self]
    (return True)))

; from javax.microedition.lcdui.Canvas import Canvas
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.graphics.RectangleFactory import RectangleFactory
; from org.allbinary.graphics.paint.NullPaintable import NullPaintable
; from org.allbinary.graphics.paint.PaintableInterface import PaintableInterface
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.thread.SynchObject import SynchObject
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.view.ViewPosition import ViewPosition
(import org.allbinary.game.input.InputFactory [InputFactory])
(defn _TestingInputSingleton_instance []
  (return (TestingInputSingleton)))

(lazy_static TestingInputSingleton "instance" _TestingInputSingleton_instance)

