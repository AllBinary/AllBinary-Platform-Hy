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
; package org.allbinary.graphics.j2me.workarea.tools
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass MouseStrings []
  (setv #^ MouseStrings instance None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv self.MOUSE_PRESSED "mousePressed")
    (setv self.MOUSE_RELEASED "mouseReleased")
    (setv self.MOUSE_CLICKED "mouseClicked")
    (setv self.MOUSE_DRAGGED "mouseDragged")
    (setv self.MOUSE_MOVED "mouseMoved")
    (setv self.MOUSE_PRESSED_LABEL (+ "MousePressed" (java_str (. (CommonSeps.getInstance) COLON_SEP))))
    (setv self.MOUSE_RELEASED_LABEL (+ "MouseReleased" (java_str (. (CommonSeps.getInstance) COLON_SEP))))
    (setv self.MOUSE_CLICKED_LABEL (+ "MouseClicked" (java_str (. (CommonSeps.getInstance) COLON_SEP))))
    (setv self.MOUSE_DRAGGED_LABEL (+ "MouseDragged" (java_str (. (CommonSeps.getInstance) COLON_SEP))))
    (setv self.MOUSE_MOVED_LABEL (+ "MouseMoved" (java_str (. (CommonSeps.getInstance) COLON_SEP))))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return MouseStrings.instance)))

; from org.allbinary.string.CommonSeps import CommonSeps
(defn _MouseStrings_instance []
  (return (MouseStrings)))

(lazy_static MouseStrings "instance" _MouseStrings_instance)

