#lang racket

(define (make-accumulator initial)
  (lambda (x)
    (set! initial (+ initial x))
    initial)
  )

; Test cases:
(define acc1 (make-accumulator 10))
(acc1 5)   ; → 15 (10 + 5)
(acc1 3)   ; → 18 (15 + 3)
(acc1 -8)  ; → 10 (18 + -8)

(define acc2 (make-accumulator 0))
(acc2 100) ; → 100
(acc2 50)  ; → 150
(acc1 2)   ; → 12 (independent from acc2!)

; Bonus challenge: Make it work with a list
(define values (make-accumulator '()))
(values 'a)      ; → (a)
(values 'b)      ; → (b a) or (a b)
(values 'c)      ; → (c b a) or (a b c)