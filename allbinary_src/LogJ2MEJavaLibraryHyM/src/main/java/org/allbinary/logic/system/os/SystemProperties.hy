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
; package org.allbinary.logic.system.os
(import __future__ [annotations])
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import os)
(import platform)
(import java.lang.JavaRuntimeStatic [lazy_static])
;ActualPlatform
(defclass SystemProperties []
  (setv #^ SystemProperties instance None)
  (defn _init_fields [self]
    (setv self.OS_NAME "os.name")
    (setv self.OS_ARCH "os.arch")
    (setv self.OS_VERSION "os.version")
    (setv self.USER_HOME "user.home")
    None)
  (defn [staticmethod] getInstance []
    (return SystemProperties.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getName [self]
    (return (System.getProperty self.OS_NAME)))
  (defn getArch [self]
    (return (System.getProperty self.OS_ARCH)))
  (defn getVersion [self]
    (return (System.getProperty self.OS_VERSION)))
  (defn getUserHomePath [self]
    (return (System.getProperty self.USER_HOME))))

(defn _SystemProperties_instance []
  (return (SystemProperties)))

(lazy_static SystemProperties "instance" _SystemProperties_instance)

