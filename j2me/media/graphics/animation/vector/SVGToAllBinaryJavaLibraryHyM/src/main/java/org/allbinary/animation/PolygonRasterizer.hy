; Generated Code Do Not Modify
; package org.allbinary.animation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PolygonRasterizer []
  (setv #^ PolygonRasterizer instance None)
  (defn [staticmethod] getInstance []
    (return PolygonRasterizer.instance))
  (defn getPixelBuffer [self svgPath pathX pathY pixelBuffer width height]
    (import org.allbinary.animation.PathParser [PathParser])
    (setv pointCount (PathParser.parsePath svgPath pathX pathY (len pathX)))
    (for [i (range 0 (len pixelBuffer))]
      (setv (get pixelBuffer i) 0xffffffff))
    (. (PolygonRasterizer.getInstance) (fillPolygon pathX pathY pointCount pixelBuffer width height 0xffff00ff))
    (return pixelBuffer))
  (defn fillPolygon [self polyX polyY numPoints buffer width height colorRGB]
    (import org.allbinary.animation.FixedPoint [FixedPoint])
    (when (< numPoints 3)
      (return))
    (setv fixedPoint (FixedPoint.getInstance))
    (setv x (* [0] numPoints))
    (setv y (* [0] numPoints))
    (setv minY height)
    (setv maxY 0)
    (for [i (range 0 numPoints)]
      (setv (get x i) (fixedPoint.toInt (get polyX i)))
      (setv (get y i) (fixedPoint.toInt (get polyY i)))
      (when (< (get y i) minY)
        (setv minY (get y i)))
      (when (> (get y i) maxY)
        (setv maxY (get y i))))
    (when (< minY 0)
      (setv minY 0))
    (when (>= maxY height)
      (setv maxY (- height 1)))
    (setv scanlineX (* [0] numPoints))
    (for [scanY (range minY (+ maxY 1))]
      (setv intersectCount 0)
      (for [i (range 0 numPoints)]
        (setv next (% (+ i 1) numPoints))
        (setv x1 (get x i))
        (setv y1 (get y i))
        (setv x2 (get x next))
        (setv y2 (get y next))
        (when (or (and (< y1 scanY) (>= y2 scanY)) (and (< y2 scanY) (>= y1 scanY)))
          (when (!= y2 y1)
            (setv interX (+ x1 (int (/ (* (- scanY y1) (- x2 x1)) (- y2 y1)))))
            (setv (get scanlineX (- (setx intersectCount (+ intersectCount 1)) 1)) interX))))
      (for [i (range 0 (- intersectCount 1))]
        (for [j (range (+ i 1) intersectCount)]
          (when (> (get scanlineX i) (get scanlineX j))
            (setv temp (get scanlineX i))
            (setv (get scanlineX i) (get scanlineX j))
            (setv (get scanlineX j) temp))))
      (for [i (range 0 intersectCount 2)]
        (when (>= (+ i 1) intersectCount)
          (break))
        (setv startX (get scanlineX i))
        (setv endX (get scanlineX (+ i 1)))
        (when (< startX 0)
          (setv startX 0))
        (when (>= endX width)
          (setv endX (- width 1)))
        (setv rowOffset (* scanY width))
        (for [pixelX (range startX (+ endX 1))]
          (setv (get buffer (+ rowOffset pixelX)) colorRGB))))
    None)
  (defn main [self args]
    (setv width 100)
    (setv height 100)
    (setv pathX (* [0] 200))
    (setv pathY (* [0] 200))
    (setv pixelBuffer (* [0] (* width height)))
    (setv svgPath "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z")
    (. (PolygonRasterizer.getInstance) (getPixelBuffer svgPath pathX pathY pixelBuffer width height))
    None))

(defn _PolygonRasterizer_instance []
  (return (PolygonRasterizer)))

(lazy_static PolygonRasterizer "instance" _PolygonRasterizer_instance)

