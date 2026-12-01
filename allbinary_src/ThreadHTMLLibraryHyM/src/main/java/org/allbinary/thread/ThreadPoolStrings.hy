; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
(defclass ThreadPoolStrings []
  (setv #^ ThreadPoolStrings instance None)
  (defn _init_fields [self]
    (setv self.ADD_TASK "addTask")
    (setv self.START_TASK "Started Task: ")
    (setv self.COMPLETE_TASK "Completed Task: ")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ThreadPoolStrings.instance)))

(defn _ThreadPoolStrings_instance []
  (return (ThreadPoolStrings)))

(lazy_static ThreadPoolStrings "instance" _ThreadPoolStrings_instance)

