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
; package org.allbinary.business.time
(import __future__ [annotations])
(defclass Time []
  (defn _init_fields [self]
    (when (not-in "timeLong" (vars self))
      (setv self.timeLong None))
    None)
  (defn __init__ [self #* args]
    (when (= (len args) 1)
      (__class__.__jconstructor1 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (if (and True (or (is (get args 0) None) (isinstance (get args 0) str)))
      (__class__._constructor1_1 self #* args)
      (__class__._constructor1_2 self #* args))
    None)
  (defn _constructor1_1 [self time]
    (__class__._init_fields self)
    (setv self.timeLong (int time))
    None)
  (defn _constructor1_2 [self time]
    (__class__._init_fields self)
    (setv self.timeLong (int time))
    None)
  (defn getLong [self]
    (return self.timeLong))
  (defn getlong [self]
    (return (int self.timeLong)))
  (defn toString [self]
    (return (str (self.getLong))))
  (defn __str__ [self]
    (return (self.toString))))


