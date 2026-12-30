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
; package org.allbinary.data.resource
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
;Android
(defclass ResourceUtil []
  (setv #^ ResourceUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.context (. (NullUtil.getInstance) NULL_OBJECT))
    (setv self.resources (. (NullUtil.getInstance) NULL_OBJECT))
    (setv self.hashMap (. (StdUtil.getInstance) (createHashtable)))
    None)
  (defn [staticmethod] getInstance []
    (return ResourceUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn setLoadingPaths [self #^ str path #^ str ext]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (self.logUtil.putF (. (CommonStrings.getInstance) NOT_IMPLEMENTED) self "setLoadingPaths")
    None)
  (defn getContext [self]
    (import android.content.Context [Context])
    (return self.context))
  (defn setContextFromActivity [self #^ Activity activity]
    (import android.app.Activity [Activity])
    (setv self.context activity)
    None)
  (defn setContext [self #^ Context aContext]
    (import android.content.Context [Context])
    (setv self.context aContext)
    None)
  (defn getResourceId [self #^ str resource]
    (import org.allbinary.debug.DebugFactory [DebugFactory])
    (import org.allbinary.debug.NoDebug [NoDebug])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv value (self.hashMap.get resource))
    (when (is-not (DebugFactory.getInstance) (NoDebug.getInstance))
      (PreLogUtil.put (str (. (StringMaker) (append resource) (append (. (CommonSeps.getInstance) COLON)) (append (str value)))) self "getResourceId"))
    (return value))
  (defn addResource [self #^ str resource #^ int value]
    (import org.allbinary.debug.DebugFactory [DebugFactory])
    (import org.allbinary.debug.NoDebug [NoDebug])
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (when (is-not (DebugFactory.getInstance) (NoDebug.getInstance))
      (PreLogUtil.put (str (. (StringMaker) (append resource) (append (. (CommonSeps.getInstance) COLON)) (append (str value)))) self "addResource")
      (when (self.containsDuplicate resource value)
        (ForcedLogUtil.log (str (. (StringMaker) (append "Found Duplicate Resource: ") (append resource))) self)))
    (self.hashMap.put resource value)
    None)
  (defn containsDuplicate [self #^ str resource #^ int value]
    (import org.allbinary.util.HashtableUtil [HashtableUtil])
    (setv objectArray (. (HashtableUtil.getInstance) (getKeysAsArray self.hashMap)))
    (setv index (len objectArray))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv integer (self.hashMap.get (get objectArray index)))
      (when (!= resource (get objectArray index))
        (when (not (java_box_same value integer))
          (when (= (int value) (int integer))
            (return True)))))
    (return False))
  (defn setResources [self #^ Resources resources]
    (import android.content.res.Resources [Resources])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append "Resource Loader: ") (append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type resources)))))) self "setResources")
    (setv self.resources resources)
    None)
  (defn getResourceAsStream [self #^ str resource]
    (import java.io.InputStream [InputStream])
    (import android.content.res.Resources [Resources])
    (setv integer (self.hashMap.get resource))
    (setv id (int integer))
    (setv resources self.resources)
    (setv inputStream (resources.openRawResource id))
    (when (is-not inputStream None)
      (return inputStream))
    (return inputStream)))

; from java.io.InputStream import InputStream
; from android.app.Activity import Activity
; from android.content.Context import Context
; from android.content.res.Resources import Resources
; from org.allbinary.debug.DebugFactory import DebugFactory
; from org.allbinary.debug.NoDebug import NoDebug
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.HashtableUtil import HashtableUtil
(defn _ResourceUtil_instance []
  (return (ResourceUtil)))

(lazy_static ResourceUtil "instance" _ResourceUtil_instance)

