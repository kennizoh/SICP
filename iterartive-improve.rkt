#lang racket

;; The general pattern
(define (iterative-improve good-enough? improve)
  (define (iterate previous-guess current-guess)
    (if (good-enough? previous-guess current-guess)
        current-guess
        (iterate current-guess (improve current-guess))))
  
  ;; Return a function that starts the iteration
  (lambda (first-guess)
    (iterate 0.0 first-guess)))

;; Use it for sqrt:
(define (sqrt x)
  ((iterative-improve
    (lambda (prev curr) 
      (< (abs (- (* curr curr) x)) 0.0000000001))  ; good-enough? for sqrt
    (lambda (guess) 
      (/ (+ guess (/ x guess)) 2)))          ; improve for sqrt
   1.0))

;; Use it for fixed-point:
(define (fixed-point f)
  ((iterative-improve
    (lambda (prev curr) 
      (< (abs (- curr prev)) 0.000000000000000000000000000001))         ; good-enough? for convergence
    f)                                        ; improve is just applying f
   1.0))

;; Tests:
(sqrt 25)
(fixed-point cos)