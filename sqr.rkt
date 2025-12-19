#lang scheme

(define (sqr x)(* x x))
(sqr 25)
(sqr (+ 2 5))
(sqr (sqr 10))

(define (sum-of-sqrs a b) (+ (sqr a)(sqr b)))

(sum-of-sqrs 3 4)

(define (subsequent-sqrs c)
  (sum-of-sqrs (+ c 1) (+ c 2)))

(subsequent-sqrs 2)