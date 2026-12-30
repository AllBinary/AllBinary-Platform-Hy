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
; package org.allbinary.logic.java.jar
(import __future__ [annotations])
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import traceback)
(defclass JarUtil []
  (defn _init_fields [self]
    (when (not-in "jarURL" (vars self))
      (setv self.jarURL None))
    None)
  (defn __init__ [self #^ URL jarURL]
    (import java.net.URL [URL])
    (__class__._init_fields self)
    (setv self.jarURL jarURL)
    None)
  (defn show [self]
    (import java.util.jar.JarInputStream [JarInputStream])
    (setv cache (* [0] 1024))
    (try
      (setv conn (self.jarURL.openConnection))
      (setv jis (JarInputStream (conn.getInputStream)))
      (while True
        (setv entry (jis.getNextJarEntry))
        (if (is-not entry None)
          (when (not (java_predicate entry "isDirectory"))
            (setv offset 0)
            (setv i 0)
            (while (!= (setx i (jis.read cache offset (if (and (<= (setx _jw (- (len cache) offset)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))) (- 1))
              (setv offset (if (and (<= (setx _jw (+ offset i)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
              (when (>= offset (len cache))
                (setv newcache (* [0] (- (& (+ (len cache) 1024 0x80000000) 0xffffffff) 0x80000000)))
                (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy cache 0 newcache 0 (len cache)))
                (setv cache newcache)))
            (setv tmp (* [0] offset))
            (. (__import__ "java.lang.System" :fromlist ["System"]) System (arraycopy cache 0 tmp 0 offset))
            (print (if (is-not (setx _js (entry.getName)) None) _js "null")))
          (break)))
      (except [ex OSError]
        (print (java_str ex) :file (. (__import__ "sys") stderr))
        (traceback.print_exception ex)))
    None)
  (defn [staticmethod] main [#^ (get list str) args]
    (import java.net.URL [URL])
    (. (JarUtil (URL "file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar")) (show))
    None))

; from java.io.IOException import IOException
; from java.net.URL import URL
; from java.net.URLConnection import URLConnection
; from java.util.jar.JarEntry import JarEntry
; from java.util.jar.JarInputStream import JarInputStream

