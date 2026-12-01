; 
; AllBinary Open License Version 1 
; Copyright (c) 2003 AllBinary 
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
; package org.allbinary.game.input.form
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass NullRTSFormInputFactory []
  (setv #^ RTSFormInput SINGLETON None)
  (defn [staticmethod] getInstance []
    (return NullRTSFormInputFactory.SINGLETON)))

; from org.allbinary.game.identification.BasicGroupFactory import BasicGroupFactory
(defn _NullRTSFormInputFactory_SINGLETON []
  (import org.allbinary.game.input.form.RTSFormInput [RTSFormInput])
  (import org.allbinary.game.identification.BasicGroupFactory [BasicGroupFactory])
  (return (RTSFormInput (. (BasicGroupFactory.getInstance) NONE_ARRAY))))

(lazy_static NullRTSFormInputFactory "SINGLETON" _NullRTSFormInputFactory_SINGLETON)

