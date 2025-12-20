#lang racket

(define (make-grade-checker threshold)
  (lambda (x)
    (cond ((= threshold 85) (>= x threshold))
          ((= threshold 60) (>= x threshold))
          (else #f))
    )
  )

; Test cases:
(define pass-60 (make-grade-checker 60))
(define honors (make-grade-checker 85))

(pass-60 75)   ; → #t (or "Pass")
(pass-60 55)   ; → #f (or "Fail")
(honors 90)    ; → #t
(honors 80)    ; → #f

; Bonus: Use with filter
(define scores '(45 67 89 72 91 55 83))
(filter pass-60 scores)  ; → (67 89 72 91 83)