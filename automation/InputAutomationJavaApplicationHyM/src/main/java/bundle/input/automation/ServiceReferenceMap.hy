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
; package bundle.input.automation
(import __future__ [annotations])
(import java.util.Map [Map])
(defclass ServiceReferenceMap [Map]
  (defn _init_fields [self]
    (when (not-in "serviceReference" (vars self))
      (setv self.serviceReference None))
    None)
  (defn __init__ [self serviceReference]
    (import org.osgi.framework.ServiceReference [ServiceReference])
    (__class__._init_fields self)
    (setv self.serviceReference serviceReference)
    None)
  (defn size [self]
    (return (- 1)))
  (defn isEmpty [self]
    (return False))
  (defn containsKey [self key]
    (return False))
  (defn containsValue [self value]
    (return False))
  (defn get [self key]
    (return (self.serviceReference.getProperty key)))
  (defn put [self key value]
    (return None))
  (defn remove [self key]
    (return None))
  (defn putAll [self m]
    None)
  (defn clear [self]
    None)
  (defn keySet [self]
    (import java.util.Set [Set])
    (setv keyStringArray (self.serviceReference.getPropertyKeys))
    (return None))
  (defn values [self]
    (import java.util.Collection [Collection])
    (return None))
  (defn entrySet [self]
    (import java.util.Set [Set])
    (return None))
  (defn [staticmethod] toString [map]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (return (str stringBuffer))))

; from java.util.Collection import Collection
; from java.util.Set import Set
; from org.osgi.framework.ServiceReference import ServiceReference
; from org.allbinary.logic.string.StringMaker import StringMaker

