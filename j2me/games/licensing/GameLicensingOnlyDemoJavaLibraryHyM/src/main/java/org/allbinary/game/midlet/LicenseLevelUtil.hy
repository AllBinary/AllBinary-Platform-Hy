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
; package org.allbinary.game.midlet
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LicenseLevelUtil []
  (setv #^ LicenseLevelUtil instance None)
  (defn [staticmethod] getInstance []
    (return LicenseLevelUtil.instance))
  (defn getMaxLevel [self maxLevel demoLevel]
    (return demoLevel)))

(defn _LicenseLevelUtil_instance []
  (return (LicenseLevelUtil)))

(lazy_static LicenseLevelUtil "instance" _LicenseLevelUtil_instance)

