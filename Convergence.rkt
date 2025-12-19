#lang racket

(define (good-enough? previous-guess current-guess)
  (< (abs (- current-guess previous-guess)) 0.00001))

(define (improve f guess)
  (f guess))  ; Apply the function to the guess

(define (find-fixed-point f previous-guess current-guess)
  (if (good-enough? previous-guess current-guess)
      current-guess
      (find-fixed-point f 
                        current-guess 
                        (improve f current-guess))))

(define (main f)
  (find-fixed-point f 0.0 1.0))

;; Test:
(main cos)
(main (lambda (x) (/ (+ x 2) 2)))