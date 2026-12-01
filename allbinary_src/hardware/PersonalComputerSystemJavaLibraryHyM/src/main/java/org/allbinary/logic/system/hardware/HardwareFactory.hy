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
; package org.allbinary.logic.system.hardware
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass HardwareFactory []
  (setv #^ HardwareFactory instance None)
  (defn [staticmethod] getInstance_j0 []
    (return HardwareFactory.instance))
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance_j1 [os]
    (import org.allbinary.logic.system.os.GenericOperatingSystem [GenericOperatingSystem])
    (import org.allbinary.logic.system.os.OperatingSystems [OperatingSystems])
    (import org.allbinary.logic.system.hardware.linux.LinuxHardware [LinuxHardware])
    (import org.allbinary.logic.system.hardware.windows.WindowsHardware [WindowsHardware])
    (try
      (setv operatingSystems (OperatingSystems.getInstance))
      (cond
        (= (. (os.getName) (compareTo operatingSystems.LINUX)) 0)
          (return (LinuxHardware))
        (>= (. (os.getName) (indexOf operatingSystems.WINDOWS)) 0)
          (return (WindowsHardware)))
      (raise (Exception (+ "No Hardware Imp for: " (os.getName))))
      (except [e Exception]
        (raise e)))
    None)
  (defn [staticmethod] getInstance [#* args]
    (return ((getattr HardwareFactory (+ "getInstance_j" (str (len args)))) #* args))))

; from org.allbinary.logic.system.os.GenericOperatingSystem import GenericOperatingSystem
; from org.allbinary.logic.system.os.OperatingSystems import OperatingSystems
; from org.allbinary.logic.system.hardware.linux.LinuxHardware import LinuxHardware
; from org.allbinary.logic.system.hardware.windows.WindowsHardware import WindowsHardware
(defn _HardwareFactory_instance []
  (return (HardwareFactory)))

(lazy_static HardwareFactory "instance" _HardwareFactory_instance)

