#lang racket

(define Hot 'Hot)
(define Cold 'Cold)
(define Mild 'Mild)

(define (classify-temp a b c)
  (cond ((and (> a 30)(> b 30)) Hot)
        ((and (> a 30)(> c 30)) Hot)
        ((and (> c 30)(> b 30)) Hot)
        ((and (< a 10)(< b 10)) Cold)
        ((and (< a 10)(< c 10)) Cold)
        ((and (< c 10)(< b 10)) Cold)
        (else Mild)
        )
  )

(classify-temp 35 32 15)  ; 'hot (2 temps > 30)
(classify-temp 5 8 25)    ; 'cold (2 temps < 10)
(classify-temp 15 20 25)  ; 'mild 
(classify-temp 35 5 40)   ; 'hot (2 temps > 30, even though 1 is < 10)
(classify-temp 5 50 24)

(define (letter-grade x)
  (cond ((and (< x 100) (> x 90)) 'A)
        ((and (< x 90) (> x 80)) 'B)
        )
  )

(letter-grade 95)
(letter-grade 85)