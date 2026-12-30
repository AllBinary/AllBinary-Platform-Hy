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
; package org.allbinary.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AllBinarySensorManager []
  (setv #^ object instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.ORIENTATION_SENSOR_INPUT "Orientation Sensor Input")
    (setv self.ORIENTATION_TYPE "Orientation Type")
    (setv self.list_ (BasicArrayListD))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is AllBinarySensorManager.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv AllBinarySensorManager.instance (AllBinarySensorManager)))
    (return AllBinarySensorManager.instance))
  (defn __init__ [self]
    (import org.allbinary.input.accelerometer.AccelerometerSensorFactory [AccelerometerSensorFactory])
    (import org.allbinary.input.gyro.GyroSensorFactory [GyroSensorFactory])
    (__class__._init_fields self)
    (try
      (GyroSensorFactory.init)
      (AccelerometerSensorFactory.init)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e)))
    None)
  (defn init [self]
    None)
  (defn getSensorNamesList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.list_))
  (defn shutdown [self]
    None))

; from org.allbinary.input.accelerometer.AccelerometerSensorFactory import AccelerometerSensorFactory
; from org.allbinary.input.gyro.GyroSensorFactory import GyroSensorFactory
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _AllBinarySensorManager_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static AllBinarySensorManager "instance" _AllBinarySensorManager_instance)

