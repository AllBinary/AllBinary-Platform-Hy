; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.graphics.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.graphics.opengles.OpenGLVUtilBase [OpenGLVUtilBase])
(defclass [java_inherited_overloads] OpenGLVUtil [OpenGLVUtilBase]
  (setv #^ OpenGLVUtil instance None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return OpenGLVUtil.instance)))

(defn _OpenGLVUtil_instance []
  (return (OpenGLVUtil)))

(lazy_static OpenGLVUtil "instance" _OpenGLVUtil_instance)

