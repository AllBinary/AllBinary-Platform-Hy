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
; package org.allbinary.emulator
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass InitEmulatorFactory []
  (setv #^ InitEmulatorFactory instance None)
  (defn _init_fields [self]
    (setv self.initEmulator False)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return InitEmulatorFactory.instance))
  (defn setInitEmulator [self initEmulator]
    (setv self.initEmulator initEmulator)
    None)
  (defn isInitEmulator [self]
    (return self.initEmulator)))

(defn _InitEmulatorFactory_instance []
  (return (InitEmulatorFactory)))

(lazy_static InitEmulatorFactory "instance" _InitEmulatorFactory_instance)

