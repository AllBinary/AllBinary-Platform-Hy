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
; package org.allbinary.android
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AndroidInfoFactory []
  (setv #^ AndroidInfoFactory instance None)
  (defn _init_fields [self]
    (import android.os.Build [Build])
    (setv self.version (int Build.VERSION.SDK))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return AndroidInfoFactory.instance))
  (defn getVersion [self]
    (return self.version)))

; from android.os.Build import Build
(defn _AndroidInfoFactory_instance []
  (return (AndroidInfoFactory)))

(lazy_static AndroidInfoFactory "instance" _AndroidInfoFactory_instance)

