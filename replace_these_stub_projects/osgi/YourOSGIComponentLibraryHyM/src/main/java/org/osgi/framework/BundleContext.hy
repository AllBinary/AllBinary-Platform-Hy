; Generated Code Do Not Modify
; package org.osgi.framework
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; Java interface
(defclass BundleContext []
  (defn getBundles [self]
    (raise (NotImplementedError)))
  (defn installBundle [self #^ str location]
    (raise (NotImplementedError)))
  (defn registerService [self #^ str clazz #^ object service #^ Dictionary properties]
    (raise (NotImplementedError)))
  (defn getService [self #^ ServiceReference reference]
    (raise (NotImplementedError)))
  (defn getServiceReferences [self #^ str clazz #^ str filter]
    (raise (NotImplementedError)))
  (defn getServiceReference [self #^ str clazz]
    (raise (NotImplementedError))))

; from java.util.Dictionary import Dictionary

