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
; package org.allbinary.game.gd.resource
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GDLazyResources []
  (setv #^ GDLazyResources instance None)
  (defn _init_fields [self]
    (setv self.imageResourceWidthArray [])
    (setv self.imageResourceHeightArray [])
    (setv self.requiredResourcesBeforeLoadingArray [])
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return GDLazyResources.instance)))

(defn _GDLazyResources_instance []
  (return (GDLazyResources)))

(lazy_static GDLazyResources "instance" _GDLazyResources_instance)

