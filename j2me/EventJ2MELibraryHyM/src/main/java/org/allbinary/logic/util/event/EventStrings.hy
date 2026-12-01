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
; package org.allbinary.logic.util.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass EventStrings []
  (setv #^ EventStrings instance None)
  (defn _init_fields [self]
    (setv self.PERFORMANCE_MESSAGE "Use Custom onEvent Methods for needed optimization")
    (setv self.TOTAL_LISTENERS "Total Listeners: ")
    (setv self.LISTENER_LABEL " Listener: ")
    (setv self.FIRE_EVENT "fireEvent")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return EventStrings.instance)))

(defn _EventStrings_instance []
  (return (EventStrings)))

(lazy_static EventStrings "instance" _EventStrings_instance)

