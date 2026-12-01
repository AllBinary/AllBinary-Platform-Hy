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
; package org.allbinary.animation
(import __future__ [annotations])
(import math)
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_equals])
(import java.lang.JavaRuntimeStatic [java_divide])
(import traceback)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass SVGAsJSONSimpleLoader []
  (setv #^ SVGAsJSONSimpleLoader instance None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.GraphicsStrings [GraphicsStrings])
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (import org.allbinary.math.PositionStrings [PositionStrings])
    (setv self.graphicsStrings (GraphicsStrings.getInstance))
    (setv self.shapeTypeFactory (ShapeTypeFactory.getInstance))
    (setv self.KEY_SVG "svg")
    (setv self.KEY_X1 "x1")
    (setv self.KEY_Y1 "y1")
    (setv self.KEY_X2 "x2")
    (setv self.KEY_Y2 "y2")
    (setv self.KEY_CX "cx")
    (setv self.KEY_CY "cy")
    (setv self.KEY_R "r")
    (setv self.KEY_X (. (PositionStrings.getInstance) X))
    (setv self.KEY_Y (. (PositionStrings.getInstance) Y))
    (setv self.ERROR_PARSE_SVG_JSON "Unable to parse SVG JSON")
    (setv self.ERROR_MISSING_KEY_PREFIX "Missing key: ")
    (setv self.ERROR_INVALID_NUMBER_PREFIX "Invalid number for key: ")
    (setv self.ERROR_EXPECTED_OBJECT_PREFIX "Expected object for: ")
    (setv self.EMPTY_POINTS (PrimitiveIntUtil.getTwoDimensionalArrayInstance))
    (setv self.SHAPE_SEPARATOR [1000 1000])
    (setv self.CIRCLE_SEGMENTS 16)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return SVGAsJSONSimpleLoader.instance))
  (defn load [self svgAsJson]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.json.me.JSONException [JSONException])
    (import org.json.me.JSONObject [JSONObject])
    (when (is svgAsJson None)
      (return self.EMPTY_POINTS))
    (try
      (setv root (JSONObject svgAsJson))
      (setv svgValue (root.opt self.KEY_SVG))
      (setv svg (if (is svgValue None) root (self.asObject svgValue self.KEY_SVG)))
      (setv pointVector (BasicArrayListD))
      (setv objectArray (svg.keysAsArray))
      (setv size (len objectArray))
      (for [index (range 0 size)]
        (setv key (get objectArray index))
        (setv value (svg.opt key))
        (cond
          (java_equals self.shapeTypeFactory.KEY_LINE key)
            (self.addShapes pointVector value self.shapeTypeFactory.LINE)
          (java_equals self.shapeTypeFactory key)
            (self.addShapes pointVector value self.shapeTypeFactory.CIRCLE)
          (or (java_equals self.shapeTypeFactory.KEY_RECT key) (java_equals self.shapeTypeFactory.KEY_RECTANGLE key))
            (self.addShapes pointVector value self.shapeTypeFactory.RECTANGLE)))
      (return (self.toPoints pointVector))
      (except [e JSONException]
        (raise (ValueError self.ERROR_PARSE_SVG_JSON e))))
    None)
  (defn addShapes [self pointVector value shapeType]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.json.me.JSONArray [JSONArray])
    (if (isinstance value JSONArray)
      (do
        (setv array value)
        (setv size (array.length))
        (for [index (range 0 size)]
          (self.addShape pointVector (array.opt index) shapeType)))
      (self.addShape pointVector value shapeType))
    None)
  (defn addShape [self pointVector value shapeType]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.json.me.JSONObject [JSONObject])
    (setv shape (self.asObject value (shapeType.getName)))
    (cond
      (= shapeType self.shapeTypeFactory.LINE)
        (self.addLine pointVector shape)
      (= shapeType self.shapeTypeFactory.CIRCLE)
        (self.addCircle pointVector shape)
      True
        (self.addRectangle pointVector shape))
    None)
  (defn addLine [self pointVector line]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.json.me.JSONObject [JSONObject])
    (self.addPoint pointVector (self.readInt line self.KEY_X1) (self.readInt line self.KEY_Y1))
    (self.addPoint pointVector (self.readInt line self.KEY_X2) (self.readInt line self.KEY_Y2))
    (self.addSeparator pointVector)
    None)
  (defn addCircle [self pointVector circle]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.json.me.JSONObject [JSONObject])
    (setv cx (self.readInt circle self.KEY_CX))
    (setv cy (self.readInt circle self.KEY_CY))
    (setv radius (self.readInt circle self.KEY_R))
    (for [index (range 0 (+ self.CIRCLE_SEGMENTS 1))]
      (setv angle (java_divide (* math.pi 2.0 index) self.CIRCLE_SEGMENTS))
      (setv x (int (int (math.floor (+ cx (* (math.cos angle) radius) 0.5)))))
      (setv y (int (int (math.floor (+ cy (* (math.sin angle) radius) 0.5)))))
      (self.addPoint pointVector x y))
    (self.addSeparator pointVector)
    None)
  (defn addRectangle [self pointVector rectangle]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.json.me.JSONObject [JSONObject])
    (setv x (self.readInt rectangle self.KEY_X 0))
    (setv y (self.readInt rectangle self.KEY_Y 0))
    (setv width (self.readInt rectangle self.graphicsStrings.WIDTH))
    (setv height (self.readInt rectangle self.graphicsStrings.HEIGHT))
    (self.addPoint pointVector x y)
    (self.addPoint pointVector (+ x width) y)
    (self.addPoint pointVector (+ x width) (+ y height))
    (self.addPoint pointVector x (+ y height))
    (self.addPoint pointVector x y)
    (self.addSeparator pointVector)
    None)
  (defn addPoint [self pointVector x y]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (pointVector.add [x y])
    None)
  (defn addSeparator [self pointVector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (pointVector.add [(get self.SHAPE_SEPARATOR 0) (get self.SHAPE_SEPARATOR 1)])
    None)
  (defn readInt_j2 [self anyType key]
    (import org.json.me.JSONObject [JSONObject])
    (setv value (anyType.get key))
    (when (is value None)
      (raise (ValueError (+ self.ERROR_MISSING_KEY_PREFIX key))))
    (return (self.toInt value key)))
  (defn readInt_j3 [self anyType key defaultValue]
    (import org.json.me.JSONObject [JSONObject])
    (try
      (when (anyType.has key)
        (setv value (anyType.get key))
        (return (self.toInt value key)))
      (except [e Exception]
        (traceback.print_exception e)))
    (return defaultValue))
  (defn readInt [self #* args]
    (setv implementation (__class__.__dict__.get (+ "readInt_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (readInt #* args))))
  (defn toInt [self value key]
    (when (isinstance value Number)
      (return (int (int (math.floor (+ (float value) 0.5))))))
    (when (isinstance value str)
      (return (int (int (math.floor (+ (float value) 0.5))))))
    (raise (ValueError (+ self.ERROR_INVALID_NUMBER_PREFIX key))))
  (defn asObject [self value name]
    (import org.json.me.JSONObject [JSONObject])
    (when (isinstance value JSONObject)
      (return value))
    (raise (ValueError (+ self.ERROR_EXPECTED_OBJECT_PREFIX name))))
  (defn toPoints [self pointVector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (when (= (pointVector.size) 0)
      (return self.EMPTY_POINTS))
    (setv points (lfor _ (range (pointVector.size)) (* [0] 2)))
    (for [index (range 0 (pointVector.size))]
      (setv point (pointVector.get index))
      (setv (get points index) point))
    (return points))
  (defn [staticmethod] main [args]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv svgAsJson (+ "{\"svg\": {\n" "    \"rect\": {\n" "        \"width\": 20,\n" "        \"fill\": \"#008c00\",\n" "        \"height\": 20\n" "    },\n" "    \"xmlns\": \"http://www.w3.org/2000/svg\",\n" "    \"width\": 20,\n" "    \"height\": 20\n" "}}\n"))
    (setv points (. (SVGAsJSONSimpleLoader.getInstance) (load svgAsJson)))
    (setv stringBuilder (StringMaker))
    (setv size (len points))
    (for [index (range 0 size)]
      (setv size2 (len (get points index)))
      (for [index2 (range 0 size2)]
        (stringBuilder.appendint (int (get (get points index) index2)))
        (stringBuilder.append (. (CommonSeps.getInstance) COMMA))))
    (print (str stringBuilder))
    None))

; from org.allbinary.graphics.GraphicsStrings import GraphicsStrings
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.math.PositionStrings import PositionStrings
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.json.me.JSONArray import JSONArray
; from org.json.me.JSONException import JSONException
; from org.json.me.JSONObject import JSONObject
(import org.allbinary.animation.ShapeTypeFactory [ShapeTypeFactory])
(defn _SVGAsJSONSimpleLoader_instance []
  (return (SVGAsJSONSimpleLoader)))

(lazy_static SVGAsJSONSimpleLoader "instance" _SVGAsJSONSimpleLoader_instance)

