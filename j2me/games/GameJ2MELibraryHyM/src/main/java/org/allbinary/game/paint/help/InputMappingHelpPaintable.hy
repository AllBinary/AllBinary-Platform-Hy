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
; package org.allbinary.game.paint.help
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import org.allbinary.game.paint.help.HelpPaintable [HelpPaintable])
(defclass [java_inherited_overloads] InputMappingHelpPaintable [HelpPaintable]
  (setv #^ str AND " and ")
  (setv #^ str SEP ", ")
  (setv #^ str MORE_THAN_TWO_IN_LIST_AND ", and ")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "commonSeps" None))
    (. (vars self) (setdefault "stringUtil" None))
    (. (vars self) (setdefault "basicColorFactory" None))
    (. (vars self) (setdefault "NONE" None))
    (. (vars self) (setdefault "EMPTY_STRING" None))
    (. (vars self) (setdefault "gameInputMappingArray" None))
    (. (vars self) (setdefault "keyMappingArray" None))
    (. (vars self) (setdefault "actionBasicColor" None))
    (. (vars self) (setdefault "inputBasicColorArray" None))
    (. (vars self) (setdefault "selectedBasicColor" None))
    (. (vars self) (setdefault "updateMyFontProperties" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.GameKeyFactory [GameKeyFactory])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.color.BasicColorUtil [BasicColorUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.commonSeps (CommonSeps.getInstance))
    (setv self.stringUtil (StringUtil.getInstance))
    (setv self.basicColorFactory (BasicColorFactory.getInstance))
    (setv self.NONE (. (GameKeyFactory.getInstance) NONE))
    (setv self.EMPTY_STRING (. (StringUtil.getInstance) EMPTY_STRING))
    (when (not-in "gameInputMappingArray" (vars self))
      (setv self.gameInputMappingArray None))
    (setv self.keyMappingArray (* [None] 0))
    (setv self.actionBasicColor (. (BasicColorUtil.getInstance) ZERO_ARRAY))
    (setv self.inputBasicColorArray (lfor _ (range 0) (* [None] 0)))
    (when (not-in "selectedBasicColor" (vars self))
      (setv self.selectedBasicColor None))
    (setv self.updateMyFontProperties (UpdateMyFontProperties))
    None)
  (defn __init__ [self #^ (get list GameInputMapping) gameInputMappingArray #^ BasicColor backgroundBasicColor #^ BasicColor basicColor]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.mapping.GameInputMapping [GameInputMapping])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ "Input Mapping" backgroundBasicColor basicColor))
    (__class__._init_fields self)
    (setv self.gameInputMappingArray gameInputMappingArray)
    (self.update self.NONE self.NONE)
    (if (or (is backgroundBasicColor self.basicColorFactory.WHITE) (is basicColor self.basicColorFactory.WHITE))
      (setv self.selectedBasicColor self.basicColorFactory.RED)
      (setv self.selectedBasicColor self.basicColorFactory.WHITE))
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import org.allbinary.game.paint.help.UpdateMyFontProperties [UpdateMyFontProperties])
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.game.input.Input [Input])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv font (graphics.getFont))
    (setv updateMyFontProperties (UpdateMyFontProperties))
    (setv updateMyFontProperties.charHeight (font.getHeight))
    (setv stringMaker (StringMaker))
    (setv inputInfo self.inputInfo)
    (setv size (len inputInfo))
    (setv updateMyFontProperties.actionStringArray (* [None] size))
    (setv updateMyFontProperties.keymappingBeginWidthArray (* [0] size))
    (setv updateMyFontProperties.actionStringDeltaXArray (* [0] size))
    (setv updateMyFontProperties.inputDeltaXArray (lfor _ (range size) (* [0] 0)))
    (setv updateMyFontProperties.sepArray (lfor _ (range size) (* [None] 0)))
    (setv updateMyFontProperties.sepWidthArray (lfor _ (range size) (* [0] 0)))
    (setv list_ None)
    (setv keyMappings None)
    (setv actionString None)
    (setv input None)
    (setv size2 0)
    (for [index (range 0 size)]
      (setv list_ (get self.keyMappingArray index))
      (setv keyMappings (self.get list_))
      (stringMaker.delete 0 (stringMaker.length))
      (setv actionString (str (. (stringMaker.append (get inputInfo index)) (append self.commonSeps.COLON) (append self.commonSeps.SPACE) (append self.commonSeps.SPACE))))
      (setv (get updateMyFontProperties.actionStringArray index) actionString)
      (stringMaker.delete 0 (stringMaker.length))
      (updateMyFontProperties.keymappingBeginWidthArray.__setitem__ index (>> (font.stringWidth (str (. (stringMaker.append (get updateMyFontProperties.actionStringArray index)) (append keyMappings)))) 1))
      (updateMyFontProperties.actionStringDeltaXArray.__setitem__ index (font.stringWidth actionString))
      (setv size2 (list_.size))
      (setv (get updateMyFontProperties.inputDeltaXArray index) (* [0] size2))
      (setv (get updateMyFontProperties.sepArray index) (* [None] size2))
      (setv (get updateMyFontProperties.sepWidthArray index) (* [0] size2))
      (for [index2 (range 0 size2)]
        (setv input (get list_.objectArray index2))
        (. (get updateMyFontProperties.inputDeltaXArray index) (__setitem__ index2 (font.stringWidth (input.getName))))
        (setv (get (get updateMyFontProperties.sepArray index) index2) self.EMPTY_STRING)
        (when (< (if (and (<= (setx _jw (+ index2 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (list_.size))
          (if (= (list_.size) 2)
            (setv (get (get updateMyFontProperties.sepArray index) index2) InputMappingHelpPaintable.AND)
            (if (= (if (and (<= (setx _jw (+ index2 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (list_.size))
              (setv (get (get updateMyFontProperties.sepArray index) index2) InputMappingHelpPaintable.MORE_THAN_TWO_IN_LIST_AND)
              (setv (get (get updateMyFontProperties.sepArray index) index2) InputMappingHelpPaintable.SEP))))
        (when (!= (get (get updateMyFontProperties.sepArray index) index2) self.EMPTY_STRING)
          (. (get updateMyFontProperties.sepWidthArray index) (__setitem__ index2 (font.stringWidth (get (get updateMyFontProperties.sepArray index) index2)))))))
    (setv self.updateMyFontProperties updateMyFontProperties)
    (java_super_call (super) "updateMeasurement" graphics)
    None)
  (defn update [self #^ GameKey selectedGameKey #^ Input selectedInput]
    (import org.allbinary.game.input.GameKey [GameKey])
    (import org.allbinary.game.input.Input [Input])
    (import org.allbinary.game.input.PlatformInputMappingFactory [PlatformInputMappingFactory])
    (import org.allbinary.game.input.mapping.GameInputMapping [GameInputMapping])
    (import org.allbinary.game.input.mapping.PersistentInputMapping [PersistentInputMapping])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv stringMaker (StringMaker))
    (self.logUtil.putF (str (. (stringMaker.append (. (CommonLabels.getInstance) START_LABEL)) (append "selected GameKey: ") (append (self.stringUtil.toString selectedGameKey)) (append " Input: ") (append (self.stringUtil.toString selectedInput)))) self self.commonStrings.UPDATE)
    (setv gameKeyMapping (. (PlatformInputMappingFactory.getInstance) (getPersistentInputMappingInstance)))
    (setv size (len self.gameInputMappingArray))
    (setv keyInfo (* [None] size))
    (setv keyMappingArray (* [None] size))
    (setv actionBasicColor (* [None] size))
    (setv inputBasicColorArray (* [None] size))
    (setv gameInputMapping None)
    (setv gameKey None)
    (setv list_ None)
    (for [index (range 0 size)]
      (setv gameInputMapping (get self.gameInputMappingArray index))
      (setv gameKey (gameInputMapping.getGameKey))
      (setv list_ (. (gameKeyMapping.getInputMapping) (getMappedInput gameKey)))
      (setv size2 (list_.size))
      (setv (get inputBasicColorArray index) (* [None] size2))
      (for [index2 (range 0 size2)]
        (setv (get (get inputBasicColorArray index) index2) self.basicColor))
      (if (is gameKey selectedGameKey)
        (do
          (stringMaker.delete 0 (stringMaker.length))
          (self.logUtil.putF (str (. (stringMaker.append "Found: selected GameKey: ") (append (self.stringUtil.toString selectedGameKey)))) self self.commonStrings.UPDATE)
          (setv (get actionBasicColor index) self.selectedBasicColor)
          (setv indexOfSelectedInput (list_.indexOf selectedInput))
          (when (>= indexOfSelectedInput 0)
            (stringMaker.delete 0 (stringMaker.length))
            (self.logUtil.putF (str (. (stringMaker.append "Found: selected Input: ") (append (self.stringUtil.toString selectedInput)))) self self.commonStrings.UPDATE)
            (setv (get (get inputBasicColorArray index) indexOfSelectedInput) self.selectedBasicColor)))
        (setv (get actionBasicColor index) self.basicColor))
      (setv (get keyInfo index) (gameInputMapping.getName))
      (setv (get keyMappingArray index) list_))
    (setv self.keyMappingArray keyMappingArray)
    (setv self.actionBasicColor actionBasicColor)
    (setv self.inputBasicColorArray inputBasicColorArray)
    (java_super_call (super) "setInputInfoP" keyInfo)
    (setv self.myFontProcessor self.updateMyFontProcessor)
    None)
  (defn get [self #^ BasicArrayList keyList]
    (import org.allbinary.game.input.Input [Input])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv stringBuffer (StringMaker))
    (setv key None)
    (setv size (keyList.size))
    (for [index (range 0 size)]
      (setv key (get keyList.objectArray index))
      (stringBuffer.append (key.getName))
      (when (< (if (and (<= (setx _jw (+ index 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (keyList.size))
        (if (= (keyList.size) 2)
          (stringBuffer.append InputMappingHelpPaintable.AND)
          (if (= (if (and (<= (setx _jw (+ index 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (keyList.size))
            (stringBuffer.append InputMappingHelpPaintable.MORE_THAN_TWO_IN_LIST_AND)
            (stringBuffer.append InputMappingHelpPaintable.SEP)))))
    (return (str stringBuffer)))
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.game.input.Input [Input])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (self.myFontProcessor.process graphics)
    (setv halfWidth (self.displayInfo.getLastHalfWidth))
    (graphics.setColor (int self.basicColor))
    (graphics.drawString self.title (if (and (<= (setx _jw (- halfWidth self.titleBeginWidth)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) self.updateMyFontProperties.charHeight self.anchor)
    (setv inputInfo self.inputInfo)
    (setv size (len inputInfo))
    (setv y 0)
    (setv deltaX 0)
    (setv size2 0)
    (setv actionString None)
    (setv input None)
    (setv list_ None)
    (setv sep None)
    (setv beginWidth 0)
    (for [index (range 0 size)]
      (setv y (if (and (<= (setx _jw (* (+ index 3) self.updateMyFontProperties.charHeight)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv deltaX 0)
      (setv list_ (get self.keyMappingArray index))
      (setv size2 (list_.size))
      (setv beginWidth (get self.updateMyFontProperties.keymappingBeginWidthArray index))
      (graphics.setColor (int (get self.actionBasicColor index)))
      (setv actionString (get self.updateMyFontProperties.actionStringArray index))
      (graphics.drawString actionString (if (and (<= (setx _jw (+ (- halfWidth beginWidth) deltaX)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) y self.anchor)
      (setv deltaX (if (and (<= (setx _jw (+ deltaX (get self.updateMyFontProperties.actionStringDeltaXArray index))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (for [index2 (range 0 size2)]
        (setv input (get list_.objectArray index2))
        (graphics.setColor (int (get (get self.inputBasicColorArray index) index2)))
        (graphics.drawString (input.getName) (if (and (<= (setx _jw (+ (- halfWidth beginWidth) deltaX)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) y self.anchor)
        (setv deltaX (if (and (<= (setx _jw (+ deltaX (get (get self.updateMyFontProperties.inputDeltaXArray index) index2))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (setv sep (get (get self.updateMyFontProperties.sepArray index) index2))
        (graphics.setColor (int self.basicColor))
        (graphics.drawString sep (if (and (<= (setx _jw (+ (- halfWidth beginWidth) deltaX)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) y self.anchor)
        (setv deltaX (if (and (<= (setx _jw (+ deltaX (get (get self.updateMyFontProperties.sepWidthArray index) index2))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.input.GameKey import GameKey
; from org.allbinary.game.input.GameKeyFactory import GameKeyFactory
; from org.allbinary.game.input.Input import Input
; from org.allbinary.game.input.PlatformInputMappingFactory import PlatformInputMappingFactory
; from org.allbinary.game.input.mapping.GameInputMapping import GameInputMapping
; from org.allbinary.game.input.mapping.PersistentInputMapping import PersistentInputMapping
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.color.BasicColorUtil import BasicColorUtil
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
(import org.allbinary.game.paint.help.UpdateMyFontProperties [UpdateMyFontProperties])

