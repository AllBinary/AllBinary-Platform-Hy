; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package javax.microedition.lcdui
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import javax.microedition.lcdui.PlatformImage [PlatformImage])
;PlatformNullImageJavaLibrary
(defclass [java_inherited_overloads] PostLoadPlatformImage [PlatformImage]
  (setv #^ PostLoadPlatformImage instance None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return PostLoadPlatformImage.instance)))

(defn _PostLoadPlatformImage_instance []
  (return (PostLoadPlatformImage)))

(lazy_static PostLoadPlatformImage "instance" _PostLoadPlatformImage_instance)

