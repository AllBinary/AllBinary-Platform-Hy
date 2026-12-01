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
(defclass GDResources []
  (setv #^ GDResources instance None)
  (defn _init_fields [self]
    (setv self.resourceStringArray [])
    (when (not-in "currentLayoutRequiredTotal" (vars self))
      (setv self.currentLayoutRequiredTotal 0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return GDResources.instance)))

(defn _GDResources_instance []
  (return (GDResources)))

(lazy_static GDResources "instance" _GDResources_instance)

