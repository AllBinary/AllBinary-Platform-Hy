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
; package org.allbinary.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.layer.LayerManagerLoggingBase [LayerManagerLoggingBase])
(defclass [java_inherited_overloads] LayerManagerLogging [LayerManagerLoggingBase]
  (setv #^ LayerManagerLogging instance None)
  (setv #^ bool removeFailed False)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "stringBuilder" None))
    (. (vars self) (setdefault "APPEND" None))
    (. (vars self) (setdefault "APPEND_" None))
    (. (vars self) (setdefault "_AT_" None))
    (. (vars self) (setdefault "ATTEMPT_REMOVE_" None))
    (. (vars self) (setdefault "REMOVE_" None))
    (. (vars self) (setdefault "REMOVE" None))
    (. (vars self) (setdefault "DID_NOT_REMOVE" None))
    (. (vars self) (setdefault "CLEAR" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.stringBuilder (StringMaker))
    (setv self.APPEND "append")
    (setv self.APPEND_ " append: ")
    (setv self._AT_ " at: ")
    (setv self.ATTEMPT_REMOVE_ " Remove Attempt: ")
    (setv self.REMOVE_ " Remove: ")
    (setv self.REMOVE "remove")
    (setv self.DID_NOT_REMOVE " Did not remove: ")
    (setv self.CLEAR " Clear List")
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return LayerManagerLogging.instance))
  (defn append [self #^ AllBinaryLayer layerInterface]
    (import org.allbinary.TsUtil [TsUtil])
    (self.stringBuilder.delete 0 (self.stringBuilder.length))
    (self.logUtil.putF (str (. (self.stringBuilder.appendint (int (. (TsUtil.getInstance) (hashCode self)))) (append self.APPEND_) (append (layerInterface.getName)))) self self.APPEND)
    None)
  (defn appendAt [self #^ AllBinaryLayer layerInterface #^ int index]
    (import org.allbinary.TsUtil [TsUtil])
    (self.stringBuilder.delete 0 (self.stringBuilder.length))
    (self.logUtil.putF (str (. (self.stringBuilder.appendint (int (. (TsUtil.getInstance) (hashCode self)))) (append self.APPEND_) (append (layerInterface.getName)) (append self._AT_) (appendint index))) self self.APPEND)
    None)
  (defn remove [self #^ AllBinaryLayer layerInterface]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (if (is layerInterface None)
      (do
        (self.stringBuilder.delete 0 (self.stringBuilder.length))
        (self.logUtil.putF (str (. (self.stringBuilder.appendint (int (. (TsUtil.getInstance) (hashCode self)))) (append self.ATTEMPT_REMOVE_) (append (. (StringUtil.getInstance) (toString layerInterface))))) self self.REMOVE))
      (do
        (self.stringBuilder.delete 0 (self.stringBuilder.length))
        (self.logUtil.putF (str (. (self.stringBuilder.appendint (int (. (TsUtil.getInstance) (hashCode self)))) (append self.ATTEMPT_REMOVE_) (append (layerInterface.getName)))) self self.REMOVE)))
    None)
  (defn removeResult [self #^ LayerManager layerManager #^ AllBinaryLayer layerInterface #^ bool result]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (cond
      (is layerInterface None)
        (do
          (self.stringBuilder.delete 0 (self.stringBuilder.length))
          (self.logUtil.putF (str (. (self.stringBuilder.appendint (int (. (TsUtil.getInstance) (hashCode self)))) (append self.REMOVE_) (append (. (StringUtil.getInstance) (toString layerInterface))))) self self.REMOVE))
      result
        (when LayerManagerLogging.removeFailed
          (self.stringBuilder.delete 0 (self.stringBuilder.length))
          (self.logUtil.putF (str (. (self.stringBuilder.appendint (int (. (TsUtil.getInstance) (hashCode self)))) (append self.REMOVE_) (append (layerInterface.getName)))) self self.REMOVE))
      True
        (do
          (self.stringBuilder.delete 0 (self.stringBuilder.length))
          (self.logUtil.putF (str (. (self.stringBuilder.appendint (int (. (TsUtil.getInstance) (hashCode self)))) (append self.DID_NOT_REMOVE) (append (layerInterface.getName)))) self self.REMOVE)
          (setv LayerManagerLogging.removeFailed True)))
    None)
  (defn log [self #^ LayerManager layerManager]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (self.stringBuilder.delete 0 (self.stringBuilder.length))
    (setv size (layerManager.getSize))
    (setv commonSeps (CommonSeps.getInstance))
    (. (self.stringBuilder.append (format (& (. (TsUtil.getInstance) (hashCode layerManager)) 0xffffffff) "x")) (append commonSeps.COLON_SEP))
    (. (self.stringBuilder.appendint size) (append commonSeps.COLON_SEP))
    (setv allBinaryLayer None)
    (for [index (range 0 size)]
      (setv allBinaryLayer (layerManager.getLayerAt index))
      (. (self.stringBuilder.append (allBinaryLayer.getName)) (append commonSeps.COMMA)))
    (self.logUtil.putF (str self.stringBuilder) self self.REMOVE)
    None)
  (defn clear [self]
    (import org.allbinary.TsUtil [TsUtil])
    (self.stringBuilder.delete 0 (self.stringBuilder.length))
    (self.logUtil.putF (str (. (self.stringBuilder.appendint (int (. (TsUtil.getInstance) (hashCode self)))) (append self.CLEAR))) self self.CLEAR)
    None))

; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps
(defn _LayerManagerLogging_instance []
  (return (LayerManagerLogging)))

(lazy_static LayerManagerLogging "instance" _LayerManagerLogging_instance)

