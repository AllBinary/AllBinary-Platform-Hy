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
; package org.allbinary.media.graphics.geography.map
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GeographicMapCellTypeFactory []
  (setv #^ GeographicMapCellTypeFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.geographicMapCellTypeArray (* [None] 512))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return GeographicMapCellTypeFactory.instance))
  (defn get [self type_]
    (return (get self.geographicMapCellTypeArray type_)))
  (defn getGeographicMapCellTypeArray [self]
    (return self.geographicMapCellTypeArray))
  (defn getStartType [self]
    (raise (RuntimeError)))
  (defn getEndType [self]
    (raise (RuntimeError)))
  (defn getEmptyType [self]
    (raise (RuntimeError)))
  (defn isPath [self cellType]
    (raise (RuntimeError))))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
(defn _GeographicMapCellTypeFactory_instance []
  (return (GeographicMapCellTypeFactory)))

(lazy_static GeographicMapCellTypeFactory "instance" _GeographicMapCellTypeFactory_instance)

