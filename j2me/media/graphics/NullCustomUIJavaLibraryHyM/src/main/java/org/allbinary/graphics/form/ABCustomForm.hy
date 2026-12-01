; Generated Code Do Not Modify
; package org.allbinary.graphics.form
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.graphics.form.CustomScreen [CustomScreen])
(defclass [java_inherited_overloads] ABCustomForm [CustomScreen]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self title items backgroundBasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn getAllitems [self]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (return (* [None] 0)))
  (defn size [self]
    (return 0))
  (defn setSelectedIndex [self index]
    None)
  (defn getSelectedIndex [self]
    (return 0))
  (defn deleteAll [self]
    None)
  (defn delete [self itemNum]
    None)
  (defn append [self item]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (return (- 1)))
  (defn insert [self itemNum item]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    None)
  (defn set [self itemNum item]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    None)
  (defn get [self itemNum]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (return (ABCustomItem.getNullInstance)))
  (defn getWidth [self]
    (raise (RuntimeError)))
  (defn paint [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn getTitle [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING))))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings

