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
; package org.allbinary.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass ImageTool []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] main [#^ (get list str) args]
    (import org.allbinary.thread.ARunnable [ARunnable])
    (import org.allbinary.image.gui.ImageToolJFrame [ImageToolJFrame])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (defclass _JavaListenerN65809 [ARunnable]
      (defn run [self]
        (import org.allbinary.image.gui.ImageToolJFrame [ImageToolJFrame])
        (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
        (import org.allbinary.string.CommonStrings [CommonStrings])
        (setv logUtil (LogUtil.getInstance))
        (setv commonStrings (CommonStrings.getInstance))
        (try
          (logUtil.putF commonStrings.START self commonStrings.RUN)
          (. (ImageToolJFrame) (setVisible True))
          (except [e Exception]
            (logUtil.put commonStrings.EXCEPTION self commonStrings.RUN e)))
        None))
    (EventQueue.invokeLater (_JavaListenerN65809))
    None))

; from org.allbinary.thread.ARunnable import ARunnable
; from org.allbinary.image.gui.ImageToolJFrame import ImageToolJFrame
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from java.awt.EventQueue import EventQueue

