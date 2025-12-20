#lang racket

(define (make-account initial-balance)
  (lambda (operation amount)
    (cond ((eq? operation 'deposit) (set! initial-balance (+ initial-balance amount)) initial-balance)
          ((eq? operation 'withdraw) (cond ((< initial-balance amount) (display "Insufficient funds") (newline))
                                           (else (set! initial-balance (- initial-balance amount)) initial-balance)
                                         ))
          ((eq? operation 'balance) initial-balance)
          (else (display "Invalid Input"))))
  )

; Test cases:
(define my-account (make-account 100))

(my-account 'deposit 50)    ; → 150 (new balance)
(my-account 'withdraw 30)   ; → 120
(my-account 'withdraw 200)  ; → "Insufficient funds" or 120 (no change)
(my-account 'balance 0)     ; → 120 (just check balance)

; Multiple independent accounts:
(define acc1 (make-account 1000))
(define acc2 (make-account 500))
(acc1 'withdraw 100)  ; → 900
(acc2 'withdraw 100)  ; → 400 (independent!)