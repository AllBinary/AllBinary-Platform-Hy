; 
; AllBinary Open License Version 1 
; Copyright (c) 2026 AllBinary 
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
; package org.allbinary.java.runtime.process.git
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [lazy_static])
;Do not use this instead just skip target, build, Application paths.
(defclass GitProcessHelper []
  (setv #^ GitProcessHelper instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.io.file.directory.TrackedStrings [TrackedStrings])
    (setv self.trackedStrings (TrackedStrings.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return GitProcessHelper.instance))
  (defn __init__ [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (__class__._init_fields self)
    (setv logUtil (LogUtil.getInstance))
    (setv commonStrings (CommonStrings.getInstance))
    (setv THIS_IS_SLOW "This is slow consider path exclusion instead")
    (logUtil.putF THIS_IS_SLOW self commonStrings.CONSTRUCTOR)
    None)
  (defn trackedFiles_j2 [self #^ str rootAsString #^ str pathspec]
    (import java.util.List [List])
    (return (self.trackedFiles rootAsString pathspec ".java")))
  (defn trackedFiles_j3 [self #^ str rootAsString #^ str pathspec #^ str suffix]
    (import java.util.ArrayList [ArrayList])
    (import java.util.List [List])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv process (. (ProcessBuilder self.trackedStrings.GIT_COMMAND self.trackedStrings.CHANGE_DIRECTORY_OPTION rootAsString self.trackedStrings.LIST_FILES_COMMAND self.trackedStrings.SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE self.trackedStrings.PATHSPEC_SEPARATOR pathspec) (redirectError ProcessBuilder.Redirect.INHERIT) (start)))
    (setv output (. (process.getInputStream) (readAllBytes)))
    (setv exitCode (process.waitFor))
    (when (!= exitCode 0)
      (raise (RuntimeError (str (. (StringMaker) (append "git ls-files failed for ") (append rootAsString) (append " with exit code ") (appendint exitCode))))))
    (setv files (ArrayList))
    (setv start 0)
    (setv relativePath None)
    (for [index (range 0 (len output))]
      (when (= (get output index) 0)
        (setv relativePath (java_new_string output start (if (and (<= (setx _jw (- index start)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) StandardCharsets.UTF_8))
        (when (relativePath.endswith suffix)
          (files.add relativePath))
        (setv start (if (and (<= (setx _jw (+ index 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))
    (return files))
  (defn trackedFiles [self #* args]
    (setv implementation (__class__.__dict__.get (+ "trackedFiles_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (trackedFiles #* args))))
  (defn isTracked [self #^ AbFile file]
    (import java.io.File [File])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.AbFileNativeUtil [AbFileNativeUtil])
    (try
      (setv nativeFile (AbFileNativeUtil.get file))
      (setv parentFile (nativeFile.getParentFile))
      (setv process (. (ProcessBuilder self.trackedStrings.GIT_COMMAND self.trackedStrings.CHANGE_DIRECTORY_OPTION (parentFile.getPath) self.trackedStrings.LIST_FILES_COMMAND self.trackedStrings.ERROR_UNMATCH_OPTION self.trackedStrings.PATHSPEC_SEPARATOR (nativeFile.getName)) (redirectErrorStream True) (start)))
      (. (process.getInputStream) (readAllBytes))
      (return (= (process.waitFor) 0))
      (except [e Exception]
        (return False)))
    None))

; from java.io.File import File
; from java.io.IOException import IOException
; from java.nio.charset.StandardCharsets import StandardCharsets
; from java.util.ArrayList import ArrayList
; from java.util.List import List
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.AbFileNativeUtil import AbFileNativeUtil
; from org.allbinary.logic.io.file.directory.TrackedStrings import TrackedStrings
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _GitProcessHelper_instance []
  (return (GitProcessHelper)))

(lazy_static GitProcessHelper "instance" _GitProcessHelper_instance)

