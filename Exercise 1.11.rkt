#lang racket

(define (f n)
  (cond ((< n 3) n)
        (else (+ (f (- n 1))
          (* (f (- n 2)) 2)
          (* (f (- n 3)) 3)))))
(f 1)
(f 2)
(f 3)
(f 4)
(f 5)
(f 6)

(define (f-iter n)
  (define (iter a b c count)
    (if (= count 0)
        a
        (iter (+ a (* 2 b) (* 3 c))
              a
              b
              (- count 1))))
  (if (< n 3)
      n
      (iter 2 1 0 (- n 2))))

(f-iter 1)
(f-iter 2)
(f-iter 3)
(f-iter 4)
(f-iter 5)
(f-iter 6)