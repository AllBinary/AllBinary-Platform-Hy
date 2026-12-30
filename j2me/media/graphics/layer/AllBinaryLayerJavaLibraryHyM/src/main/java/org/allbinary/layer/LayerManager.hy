; Generated Code Do Not Modify
; package org.allbinary.layer
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(defclass LayerManager []
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.ABSystemWrapper [ABSystemWrapper])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.systemWrapper (ABSystemWrapper.getInstance))
    (setv self.tsUtil (TsUtil.getInstance))
    (when (not-in "layerManagerLogging" (vars self))
      (setv self.layerManagerLogging None))
    (setv self.list_ (BasicArrayListD))
    (setv self.anyType (SynchObject))
    None)
  (defn __init__ [self #^ LayerManagerLoggingBase layerManagerLogging]
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (setv self.layerManagerLogging layerManagerLogging)
    None)
  (defn contains [self #^ AllBinaryLayer layerInterface]
    (return (self.list_.contains layerInterface)))
  (defn update [self #^ AllBinaryLayer layerInterface]
    (setv had (self.list_.remove layerInterface))
    (when had
      (setv nextLayerInterface None)
      (setv size (self.list_.size))
      (for [index (range 0 size)]
        (setv nextLayerInterface (self.list_.get index))
        (when (> (layerInterface.getZP) (nextLayerInterface.getZP))
          (self.list_.addAt index layerInterface)
          (return)))
      (self.list_.add layerInterface))
    None)
  (defn insert [self #^ AllBinaryLayer layerInterface]
    (setv nextLayerInterface None)
    (setv size (self.list_.size))
    (for [index (range 0 size)]
      (setv nextLayerInterface (self.list_.get index))
      (when (> (layerInterface.getZP) (nextLayerInterface.getZP))
        (self.appendAt layerInterface index)
        (return)))
    (self.append layerInterface)
    None)
  (defn append [self #^ AllBinaryLayer layerInterface]
    (self.layerManagerLogging.append layerInterface)
    (self.list_.add layerInterface)
    None)
  (defn appendAt [self #^ AllBinaryLayer layerInterface #^ int index]
    (self.layerManagerLogging.appendAt layerInterface index)
    (self.list_.addAt index layerInterface)
    None)
  (defn remove [self #^ AllBinaryLayer layerInterface]
    (with [(java_monitor self.anyType)]
      (self.layerManagerLogging.remove layerInterface)
      (setv result (self.list_.remove layerInterface))
      (self.layerManagerLogging.removeResult self layerInterface result))
    None)
  (defn getLayerAt [self #^ int index]
    (return (get self.list_.objectArray index)))
  (defn getSize [self]
    (return (self.list_.size)))
  (defn cleanup [self]
    (with [(java_monitor self.anyType)]
      (self.list_.clear)
      (self.layerManagerLogging.clear)
      (self.tsUtil.gc)
      (self.tsUtil.gc))
    None)
  (defn paint [self #^ Graphics g #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (with [(java_monitor self.anyType)]
      (setv comp None)
      (setv index (self.list_.size))
      (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
        (setv comp (get self.list_.objectArray index))
        (when (and (is-not comp None) (java_predicate comp "isVisible"))
          (comp.paint g))))
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.thread.SynchObject import SynchObject
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.ABSystemWrapper import ABSystemWrapper

