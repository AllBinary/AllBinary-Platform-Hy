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
; package org.allbinary.logic.system.loader
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import gc)
(import java.lang.ClassLoader [ClassLoader])
(defclass NativeLibraryHelperWrapper []
  (defn _init_fields [self]
    (when (not-in "libraryName" (vars self))
      (setv self.libraryName None))
    (when (not-in "loader" (vars self))
      (setv self.loader None))
    (when (not-in "anyType" (vars self))
      (setv self.anyType None))
    None)
  (defn __init__ [self #^ str libraryName]
    (__class__._init_fields self)
    (self.setLibraryName libraryName)
    None)
  (defn load [self]
    (import org.allbinary.logic.system.loader.NativeLibraryClassLoader [NativeLibraryClassLoader])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv params (* [None] 1))
    (setv (get params 0) (self.getLibraryName))
    (setv classes (* [None] 1))
    (setv (get classes 0) (type (self.getLibraryName)))
    (setv self.loader (NativeLibraryClassLoader (. (__import__ "java.lang.ClassLoader" :fromlist ["ClassLoader"]) ClassLoader (getSystemClassLoader))))
    (setv myClass (self.loader.loadClass "dynamic.NativeLibraryHelper"))
    (setv constructor (myClass.getConstructor classes))
    (setv self.anyType (constructor.newInstance params))
    (setv commonStrings (CommonStrings.getInstance))
    (setv method (. (type self.anyType) (getMethod commonStrings.LOAD None)))
    (method.invoke self.anyType None)
    None)
  (defn unload [self]
    (setv self.anyType None)
    (setv self.loader None)
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (gc))
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (gc))
    None)
  (defn toString [self]
    (return (+ "Library: " (if (is-not (setx _js (self.getLibraryName)) None) _js "null"))))
  (defn __str__ [self]
    (return (self.toString)))
  (defn getLibraryName [self]
    (return self.libraryName))
  (defn setLibraryName [self #^ str libraryName]
    (setv self.libraryName libraryName)
    None))

; from java.lang.reflect.Constructor import Constructor
; from java.lang.reflect.Method import Method
; from org.allbinary.string.CommonStrings import CommonStrings

