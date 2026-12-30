; Generated Code Do Not Modify
; package javax.microedition.lcdui
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import javax.microedition.lcdui.CommandListener [CommandListener])
(defclass NullCommandListener [CommandListener]
  (setv #^ NullCommandListener NULL_COMMAND_LISTENER None)
  (defn commandAction [self #^ Command c #^ Displayable d]
    None))

(defn _NullCommandListener_NULL_COMMAND_LISTENER []
  (return (NullCommandListener)))

(lazy_static NullCommandListener "NULL_COMMAND_LISTENER" _NullCommandListener_NULL_COMMAND_LISTENER)

