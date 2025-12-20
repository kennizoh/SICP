#lang racket

(define (make-converter from-unit to-unit formula)
  (lambda (x) (formula x))
  )

; Test cases:
(define celsius-to-fahrenheit 
  (make-converter "Celsius" "Fahrenheit" 
                  (lambda (c) (+ (* c 9/5) 32))))

(define fahrenheit-to-celsius
  (make-converter "Fahrenheit" "Celsius"
                  (lambda (f) (* (- f 32) 5/9))))

(celsius-to-fahrenheit 0)    ; Should display something and return 32
(celsius-to-fahrenheit 100)  ; Should return 212
(fahrenheit-to-celsius 32)   ; Should return 0