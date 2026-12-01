; Generated Code Do Not Modify
; package org.bouncycastle.jce.provider
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.security.Provider [Provider])
(defclass [java_inherited_overloads] BouncyCastleProvider [Provider]
  (setv #^ str info "BouncyCastle Security Provider v1.41")
  (setv #^ str PROVIDER_NAME "BC")
  (defn __init__ [self]
    (. (super) (__init__ BouncyCastleProvider.PROVIDER_NAME 1.41 BouncyCastleProvider.info))
    None)
  (defn setParameter [self parameterName parameter]
    None))


