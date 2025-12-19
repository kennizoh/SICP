#lang racket

(define (expmod a n m)
  (cond ((= n 0) 1)
        ((even? n)
         (remainder (sqr (expmod a (/ n 2) m)) m))
        (else (remainder (* a (expmod a (- n 1) m)) m))))

(define (fermat-test n)
  (define (try-it? a)
    (= (expmod a n n) a))
  (try-it? (+ 1 (random (- n 1))))
  )

(define (fermat n times)
  (cond ((= times 0) true)
        ((fermat-test n) (fermat n (- times 1)))
        (else false)))

(fermat 57 10)
(fermat 101 10)
(remainder 3 7)

