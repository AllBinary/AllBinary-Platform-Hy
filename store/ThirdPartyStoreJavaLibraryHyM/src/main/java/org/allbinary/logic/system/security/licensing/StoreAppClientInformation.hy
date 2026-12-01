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
; package org.allbinary.logic.system.security.licensing
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.thirdparty.store.LongArrayIdentifierInterface [LongArrayIdentifierInterface])
(import org.allbinary.logic.system.security.licensing.AbeClientInformation [AbeClientInformation])
(defclass [java_inherited_overloads] StoreAppClientInformation [#* (java_bases AbeClientInformation LongArrayIdentifierInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "longArrayIdentifier" None))
    None)
  (defn _init_fields [self]
    (when (not-in "longArrayIdentifier" (vars self))
      (setv self.longArrayIdentifier None))
    None)
  (defn __init__ [self name version specialName shortName longArrayIdentifier]
    (__class__._java_defaults self)
    (. (super) (__init__ name version specialName shortName))
    (__class__._init_fields self)
    (setv self.longArrayIdentifier longArrayIdentifier)
    None)
  (defn getLongArrayIdentifier [self]
    (return self.longArrayIdentifier)))


