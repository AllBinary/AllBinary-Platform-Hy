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
(defclass [java_inherited_overloads] AdminConfigurationTag [TableTag]
  (defn __init__ [self]
    (import admin.taghelpers.AdminConfigurationHelperFactory [AdminConfigurationHelperFactory])
    (import admin.taghelpers.AdminConfigurationRequestHelperFactory [AdminConfigurationRequestHelperFactory])
    (. (super) (__init__))
    (self.setTagHelperFactory (AdminConfigurationHelperFactory))
    (self.setTagRequestHelperFactory (AdminConfigurationRequestHelperFactory))
    None))

; from admin.taghelpers.AdminConfigurationHelperFactory import AdminConfigurationHelperFactory
; from admin.taghelpers.AdminConfigurationRequestHelperFactory import AdminConfigurationRequestHelperFactory

