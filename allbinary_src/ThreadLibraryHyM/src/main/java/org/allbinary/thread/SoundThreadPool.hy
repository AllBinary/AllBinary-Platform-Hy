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
; package org.allbinary.thread
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass SoundThreadPool []
  (setv #^ ThreadPool instance None)
  (defn [staticmethod] getInstance []
    (return SoundThreadPool.instance)))

(defn _SoundThreadPool_instance []
  (import org.allbinary.thread.ThreadPool [ThreadPool])
  (import org.allbinary.thread.ThreadPool [ThreadPool])
  (return (ThreadPool "Sound" 1 ThreadPool.NORMAL_PRIORITY)))

(lazy_static SoundThreadPool "instance" _SoundThreadPool_instance)

