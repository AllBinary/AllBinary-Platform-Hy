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
; package org.allbinary.logic.communication.http.request
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass HttpRequestUtil []
  (setv #^ HttpRequestUtil instance None)
  (defn [staticmethod] getInstance []
    (return HttpRequestUtil.instance))
  (defn __init__ [self]
    None)
  (defn getLastSeparatorIndex [self requestPath]
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (setv beginIndex (requestPath.rfind (. (AbPathData.getInstance) SEPARATOR)))
    (when (< beginIndex 0)
      (setv beginIndex (requestPath.rfind "\\")))
    (return beginIndex))
  (defn generateFileName [self requestPath]
    (setv beginIndex (self.getLastSeparatorIndex requestPath))
    (if (< beginIndex 0)
      (return requestPath)
      (return (cut requestPath (+ beginIndex 1) None None)))
    None))

; from org.allbinary.logic.io.path.AbPathData import AbPathData
(defn _HttpRequestUtil_instance []
  (return (HttpRequestUtil)))

(lazy_static HttpRequestUtil "instance" _HttpRequestUtil_instance)

