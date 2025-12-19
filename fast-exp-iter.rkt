#lang racket

(define (fast-iter b n)
  (fast-exp-iter b n 1)
)

(define (fast-exp-iter b n a)

  (define (iseven? x)
    (= (remainder x 2) 0))

  (define (sqr x)
    (* x x))
  
  (cond ((= n 0) a)
        ((not (iseven? n)) (fast-exp-iter b (- n 1) (* a b)))
        (else (fast-exp-iter (sqr b) (/ n 2) a))
      ))

(fast-iter 2 4)

(fast-iter 2 5)

(fast-iter 2 6)

(fast-iter 4 4)