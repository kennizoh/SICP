#lang racket

(define (pipe . functions)
  (lambda (x)
    (define (apply-funcs funcs value)
      (if (null? funcs)
          value
          (apply-funcs (cdr funcs) ((car funcs) value))))
    (apply-funcs functions x)))

; Test cases:
(define add-ten (lambda (x) (+ x 10)))
(define double (lambda (x) (* x 2)))
(define square (lambda (x) (* x x)))

(define process (pipe add-ten double square))
(process 5)  ; → ((5 + 10) * 2)2 = (15 * 2)2 = 302 = 900

(define simple (pipe square double))
(simple 3)  ; → (32 * 2) = 18

; Single function should also work:
(define just-square (pipe square))
(just-square 4)  ; → 16