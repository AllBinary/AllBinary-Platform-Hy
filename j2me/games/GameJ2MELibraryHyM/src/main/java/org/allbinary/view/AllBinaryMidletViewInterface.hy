; Generated Code Do Not Modify
; package org.allbinary.view
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.configuration.event.GameInitializedListenerInterface [GameInitializedListenerInterface])
(import org.allbinary.game.midlet.DemoGameMidletEventListener [DemoGameMidletEventListener])
(import org.allbinary.midlet.MidletCompositeInterface [MidletCompositeInterface])
(import org.allbinary.view.EmulatorViewInterface [EmulatorViewInterface])
; Java interface
(defclass [java_inherited_overloads] AllBinaryMidletViewInterface [#* (java_bases MidletCompositeInterface EmulatorViewInterface DemoGameMidletEventListener GameInitializedListenerInterface)]
  (defn onResume [self]
    (raise (NotImplementedError)))
  (defn onPause [self]
    (raise (NotImplementedError)))
  (defn onDestroy [self]
    (raise (NotImplementedError))))


