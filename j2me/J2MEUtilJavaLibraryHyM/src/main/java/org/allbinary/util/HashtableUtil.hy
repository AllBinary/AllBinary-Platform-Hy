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
; package org.allbinary.util
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass HashtableUtil []
  (setv #^ HashtableUtil instance None)
  (defn _init_fields [self]
    (setv self.enumerationUtil (EnumerationUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return HashtableUtil.instance))
  (defn putAll [self fromHashtable hashtable]
    (import java.util.Enumeration [Enumeration])
    (setv enumeration (fromHashtable.keys))
    (setv keyCanBeNull None)
    (setv valueCanBeNull None)
    (while (self.enumerationUtil.hasMoreElements enumeration)
      (setv keyCanBeNull (self.enumerationUtil.nextElement enumeration))
      (setv valueCanBeNull (hashtable.get keyCanBeNull))
      (if (is valueCanBeNull None)
        None
        (hashtable.put keyCanBeNull valueCanBeNull)))
    None)
  (defn getKeysAsArray [self hashtable]
    (import java.util.Enumeration [Enumeration])
    (setv objectArray (* [None] (hashtable.size)))
    (setv index 0)
    (setv enumeration (hashtable.keys))
    (while (self.enumerationUtil.hasMoreElements enumeration)
      (setv (get objectArray (- (setx index (+ index 1)) 1)) (self.enumerationUtil.nextElement enumeration)))
    (return objectArray))
  (defn getKeysAsList [self hashtable]
    (import org.allbinary.util.BasicArrayListS [BasicArrayListS])
    (import java.util.Enumeration [Enumeration])
    (setv list_ (BasicArrayListS (hashtable.size)))
    (setv enumeration (hashtable.keys))
    (while (self.enumerationUtil.hasMoreElements enumeration)
      (list_.add (self.enumerationUtil.nextElement enumeration)))
    (return list_)))

; from java.util.Enumeration import Enumeration
; from jsinterop.annotations.JsType import JsType
(import org.allbinary.util.EnumerationUtil [EnumerationUtil])
(defn _HashtableUtil_instance []
  (return (HashtableUtil)))

(lazy_static HashtableUtil "instance" _HashtableUtil_instance)

