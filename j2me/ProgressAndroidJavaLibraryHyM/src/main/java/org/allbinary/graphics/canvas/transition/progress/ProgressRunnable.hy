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
; package org.allbinary.graphics.canvas.transition.progress
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.thread.ARunnable [ARunnable])
(defclass [java_inherited_overloads] ProgressRunnable [ARunnable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "midletActivity" None))
    (. (vars self) (setdefault "progressCanvas" None))
    None)
  (defn _init_fields [self]
    (when (not-in "midletActivity" (vars self))
      (setv self.midletActivity None))
    (when (not-in "progressCanvas" (vars self))
      (setv self.progressCanvas None))
    None)
  (defn __init__ [self midletActivity progressCanvas]
    (__class__._java_defaults self)
    (import android.app.Activity [Activity])
    (import org.allbinary.android.activity.MidletActivityBase [MidletActivityBase])
    (import org.allbinary.android.activity.SimpleProgressActivityInterface [SimpleProgressActivityInterface])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv midletActivity2 midletActivity)
    (setv self.midletActivity midletActivity2)
    (setv self.progressCanvas progressCanvas)
    None)
  (defn run [self]
    None))

; from android.app.Activity import Activity
; from org.allbinary.android.activity.MidletActivityBase import MidletActivityBase
; from org.allbinary.android.activity.SimpleProgressActivityInterface import SimpleProgressActivityInterface

