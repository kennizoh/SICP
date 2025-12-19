#lang racket

(define (iseven? x)
  (= (remainder x 2) 0))

(define (sqr x)
  (* x x))

(define (fact-exp-recur b n)
  (cond ((= n 0) 1)
        ((not (iseven? n)) (* b (fact-exp-recur b (- n 1))))
        (else (sqr (fact-exp-recur b (/ n 2))))
      ))

(fact-exp-recur 2 4)
(fact-exp-recur 2 5)
(fact-exp-recur 2 6)
(fact-exp-recur 2 7)
(fact-exp-recur 2 8)
(fact-exp-recur 2 9)
(fact-exp-recur 2 10)

(define (fact-exp b n)
  (define fact-exp-iter b n c)
  (cond ((= n 0) 1)
        ))