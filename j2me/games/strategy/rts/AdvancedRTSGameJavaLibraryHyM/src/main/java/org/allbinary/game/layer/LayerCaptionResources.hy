; 
; AllBinary Open License Version 1 
; Copyright (c) 2002 AllBinary 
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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LayerCaptionResources []
  (setv #^ LayerCaptionResources instance None)
  (defn _init_fields [self]
    (setv self.RESOURCE "/unit_message_bubbled_box.png")
    None)
  (defn [staticmethod] getInstance []
    (return LayerCaptionResources.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _LayerCaptionResources_instance []
  (return (LayerCaptionResources)))

(lazy_static LayerCaptionResources "instance" _LayerCaptionResources_instance)

