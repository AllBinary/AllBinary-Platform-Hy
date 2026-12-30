; Generated Code Do Not Modify
; package org.bouncycastle.jce.provider
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.security.Provider [Provider])
(defclass [java_inherited_overloads] BouncyCastleProvider [Provider]
  (setv #^ str info "BouncyCastle Security Provider v1.41")
  (setv #^ str PROVIDER_NAME "BC")
  (defn __init__ [self]
    (. (super) (__init__ BouncyCastleProvider.PROVIDER_NAME 1.41 BouncyCastleProvider.info))
    None)
  (defn setParameter [self #^ str parameterName #^ object parameter]
    None))


