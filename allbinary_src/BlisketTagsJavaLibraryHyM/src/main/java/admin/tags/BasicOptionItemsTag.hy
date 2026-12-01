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
; package admin.tags
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import admin.tags.TableTag [TableTag])
(defclass [java_inherited_overloads] BasicOptionItemsTag [TableTag]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "propertiesHashMap" None))
    None)
  (defn _init_fields [self]
    (when (not-in "propertiesHashMap" (vars self))
      (setv self.propertiesHashMap None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import admin.taghelpers.BasicOptionItemsHelperFactory [BasicOptionItemsHelperFactory])
    (import admin.taghelpers.BasicOptionItemsRequestHelperFactory [BasicOptionItemsRequestHelperFactory])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.setTagHelperFactory (BasicOptionItemsHelperFactory))
    (self.setTagRequestHelperFactory (BasicOptionItemsRequestHelperFactory))
    None))

; from java.util.HashMap import HashMap
; from admin.taghelpers.BasicOptionItemsHelperFactory import BasicOptionItemsHelperFactory
; from admin.taghelpers.BasicOptionItemsRequestHelperFactory import BasicOptionItemsRequestHelperFactory

