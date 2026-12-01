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
; package org.allbinary.logic.system.os
(import __future__ [annotations])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OperatingSystemFactory []
  (setv #^ OperatingSystemFactory instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.genericOperatingSystem NoOperatingSystem.NO_OPERATING_SYSTEM)
    (setv self.hasDetected False)
    None)
  (defn [staticmethod] getInstance []
    (return OperatingSystemFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getOperatingSystemInstance [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_getOperatingSystemInstance_unlocked") (__get__ self __class__)))))
    None)
  (defn _getOperatingSystemInstance_unlocked [self]
    (import org.allbinary.logic.system.os.SystemProperties [SystemProperties])
    (import org.allbinary.logic.system.os.OperatingSystems [OperatingSystems])
    (import org.allbinary.logic.system.os.OperatingSystems [OperatingSystems])
    (import org.allbinary.logic.system.os.NoOperatingSystem [NoOperatingSystem])
    (import org.allbinary.logic.system.os.android.AndroidOperatingSystemFactory [AndroidOperatingSystemFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (try
      (setv systemProperties (SystemProperties.getInstance))
      (setv osName (systemProperties.getName))
      (when (not self.hasDetected)
        (setv self.hasDetected True)
        (cond
          (>= (osName.find (. (OperatingSystems.getInstance) ANDROID)) 0)
            (do
              (self.logUtil.putF "Found a Android OS" self commonStrings.GET_INSTANCE)
              (setv self.genericOperatingSystem (. (AndroidOperatingSystemFactory.getInstance) (getOperatingSystemInstance)))
              (self.logUtil.putF (str (. (StringMaker) (append "Operating System Info: ") (append (str self.genericOperatingSystem)))) self commonStrings.GET_INSTANCE))
          (>= (osName.find (. (OperatingSystems.getInstance) HARMONY)) 0)
            (do
              (self.logUtil.putF "Found a Harmony OS" self commonStrings.GET_INSTANCE)
              (setv self.genericOperatingSystem (. (AndroidOperatingSystemFactory.getInstance) (getOperatingSystemInstance)))
              (self.logUtil.putF (str (. (StringMaker) (append "Operating System Info: ") (append (str self.genericOperatingSystem)))) self commonStrings.GET_INSTANCE))
          True
            (raise (Exception (str (. (StringMaker) (append "OS Not Supported: ") (append osName)))))))
      (except [e Exception]
        (setv self.genericOperatingSystem NoOperatingSystem.NO_OPERATING_SYSTEM)
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e)))
    (return self.genericOperatingSystem)))

; from org.allbinary.logic.system.os.android.AndroidOperatingSystemFactory import AndroidOperatingSystemFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.logic.system.os.NoOperatingSystem [NoOperatingSystem])
(defn _OperatingSystemFactory_instance []
  (return (OperatingSystemFactory)))

(lazy_static OperatingSystemFactory "instance" _OperatingSystemFactory_instance)

