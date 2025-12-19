#lang racket

(define (sqr a)
  (* a a))

(define (good-enough? y-prev y)
  (< (abs (- y y-prev)) (* y 0.0000001)))

(define (improve y x)
  (/ (+ (/ x (sqr y)) (* 2 y)) 3))

(define (cbrt-iter y-prev y x)
  (if (good-enough? y-prev y)
      y
      (cbrt-iter y (improve y x) x)
      ))

(define (cbrt x)
  (cbrt-iter 0.0 1.0 x))

(cbrt 1000000000000000000000000000000)