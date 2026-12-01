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
; package javax.microedition.lcdui
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass NullImage []
  (setv #^ (get list Image) NULL_IMAGE_ARRAY (* [None] 0))
  (setv #^ Image NULL_IMAGE None))

(defn _NullImage_NULL_IMAGE []
  (import javax.microedition.lcdui.Image [Image])
  (return (Image)))

(lazy_static NullImage "NULL_IMAGE" _NullImage_NULL_IMAGE)

