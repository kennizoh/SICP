#lang racket

(define (square a) (* a a))

(define (improve guess x)
  (/ (+ guess (/ x guess)) 2))

;; Your modified good-enough? - now takes previous guess too!
(define (good-enough? previous-guess current-guess x)
  (< (abs (- current-guess previous-guess)) 
     (* current-guess 0.000001)))  ; Change is < 0.1% of current guess

;; Modified sqrt-iter - now tracks previous guess
(define (sqrt-iter previous-guess current-guess x)
  (if (good-enough? previous-guess current-guess x)
      current-guess
      (sqrt-iter current-guess                    ; current becomes previous
                 (improve current-guess x)        ; improved becomes current
                 x)))

;; Wrapper function to start the process
(define (sqrt x)
  (sqrt-iter 0.0 1.0 x))  ; Start with previous=0, current=1

;; Test it:
(sqrt 25)
(sqrt 0.0001)
(sqrt 100000000)