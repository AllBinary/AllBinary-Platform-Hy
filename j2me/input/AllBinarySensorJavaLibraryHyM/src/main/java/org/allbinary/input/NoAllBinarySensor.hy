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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.input.AllBinarySensor [AllBinarySensor])
(defclass [java_inherited_overloads] NoAllBinarySensor [AllBinarySensor]
  (setv #^ NoAllBinarySensor instance None)
  (defn [staticmethod] getInstance []
    (return NoAllBinarySensor.instance))
  (defn __init__ [self]
    (. (super) (__init__))
    None))

(defn _NoAllBinarySensor_instance []
  (return (NoAllBinarySensor)))

(lazy_static NoAllBinarySensor "instance" _NoAllBinarySensor_instance)

