#lang racket

(define (make-adder y)
  (lambda (x) (+ x y)))

(define (make-multiplier y)
  (lambda (x) (* x y)))

(define (adder-5 n)
  ((make-adder n) 5))

(define (multiplier-5 n)
  ((make-multiplier n) 5))

(adder-5 10)
(multiplier-5 10)

