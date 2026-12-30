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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.util.Map [Map])
(defclass ServiceReferenceMap [Map]
  (defn _init_fields [self]
    (when (not-in "serviceReference" (vars self))
      (setv self.serviceReference None))
    None)
  (defn __init__ [self #^ ServiceReference serviceReference]
    (import org.osgi.framework.ServiceReference [ServiceReference])
    (__class__._init_fields self)
    (setv self.serviceReference serviceReference)
    None)
  (defn size [self]
    (return (- 1)))
  (defn isEmpty [self]
    (return False))
  (defn containsKey [self #^ object key]
    (return False))
  (defn containsValue [self #^ object value]
    (return False))
  (defn get [self #^ object key]
    (return (self.serviceReference.getProperty key)))
  (defn put [self #^ object key #^ object value]
    (return None))
  (defn remove [self #^ object key]
    (return None))
  (defn putAll [self #^ (get Map #(object object)) m]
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
  (defn [staticmethod] toString [#^ (get Map #(object object)) map]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (return (str stringBuffer))))

; from java.util.Collection import Collection
; from java.util.Set import Set
; from org.osgi.framework.ServiceReference import ServiceReference
; from org.allbinary.logic.string.StringMaker import StringMaker

