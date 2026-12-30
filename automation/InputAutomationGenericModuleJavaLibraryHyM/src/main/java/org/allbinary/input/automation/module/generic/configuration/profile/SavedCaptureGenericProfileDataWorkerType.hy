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
; package org.allbinary.input.automation.module.generic.configuration.profile
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType [GenericProfileDataWorkerType])
(defclass [java_inherited_overloads] SavedCaptureGenericProfileDataWorkerType [GenericProfileDataWorkerType]
  (setv #^ SavedCaptureGenericProfileDataWorkerType SAVED_CAPTURE None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "path" None))
    (. (vars self) (setdefault "lastFrame" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "path" (vars self))
      (setv self.path None))
    (when (not-in "lastFrame" (vars self))
      (setv self.lastFrame 0))
    None)
  (defn __init__ [self #^ str name #^ str path #^ int lastFrame]
    (__class__._java_defaults self)
    (. (super) (__init__ name))
    (__class__._init_fields self)
    (self.setPath path)
    (self.setLastFrame lastFrame)
    None)
  (defn getPath [self]
    (return self.path))
  (defn setPath [self #^ str path]
    (setv self.path path)
    None)
  (defn getLastFrame [self]
    (return self.lastFrame))
  (defn setLastFrame [self #^ int lastFrame]
    (setv self.lastFrame lastFrame)
    None))

; from org.allbinary.input.media.image.InputImageType import InputImageType
(defn _SavedCaptureGenericProfileDataWorkerType_SAVED_CAPTURE []
  (import org.allbinary.input.media.image.InputImageType [InputImageType])
  (return (SavedCaptureGenericProfileDataWorkerType (+ "Saved " (java_str (InputImageType.CAPTURE.getName))) "c:\\share\\captures\\2\\" 100)))

(lazy_static SavedCaptureGenericProfileDataWorkerType "SAVED_CAPTURE" _SavedCaptureGenericProfileDataWorkerType_SAVED_CAPTURE)

