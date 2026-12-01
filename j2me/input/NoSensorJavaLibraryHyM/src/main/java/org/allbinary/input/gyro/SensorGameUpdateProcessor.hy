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
; package org.allbinary.input.gyro
(import __future__ [annotations])
(defclass SensorGameUpdateProcessor []
  (defn _init_fields [self]
    (import org.allbinary.input.NoAllBinarySensor [NoAllBinarySensor])
    (setv self.inputSensor (NoAllBinarySensor.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn setInputSensor [self inputSensor]
    (import org.allbinary.input.AllBinarySensor [AllBinarySensor])
    (setv self.inputSensor inputSensor)
    None)
  (defn getInputSensor [self]
    (import org.allbinary.input.AllBinarySensor [AllBinarySensor])
    (return self.inputSensor))
  (defn process [self anyType]
    None)
  (defn sendNotifications [self anyType]
    None)
  (defn isAnySensor [self]
    (import org.allbinary.input.NoAllBinarySensor [NoAllBinarySensor])
    (if (= self.inputSensor (NoAllBinarySensor.getInstance))
      (return False)
      (return True))
    None)
  (defn setNoSensors [self]
    (import org.allbinary.input.NoAllBinarySensor [NoAllBinarySensor])
    (self.setInputSensor (NoAllBinarySensor.getInstance))
    None))

; from org.allbinary.input.AllBinarySensor import AllBinarySensor
; from org.allbinary.input.NoAllBinarySensor import NoAllBinarySensor

