#lang racket

(define (square x)
  (* x x))

(define (sumofsquares a b)
  (+ (square a) (square b))
  )

(define (>= a b)
  (or (> a b) (= a b))
  )

(define (sumofbiggerofthree i j k)
  (or (and (>= i j) (>= j k) (sumofsquares i j))
      (and (>= i j) (>= k j) (sumofsquares i k))

      (and (>= j k) (>= k i) (sumofsquares j k))
      (and (>= k j) (>= j i) (sumofsquares k j))

      (and (>= j k) (>= i k) (sumofsquares i j))
      (and (>= j i) (>= i k) (sumofsquares i j))

      (and (>= k j) (>= i j) (sumofsquares k i))
      )
  )

;; Case 1: a is smallest
(sumofbiggerofthree 1 4 3)  ; Expected: 42 + 32 = 25
(sumofbiggerofthree 1 3 4)  ; Expected: 32 + 42 = 25

;; Case 2: b is smallest  
(sumofbiggerofthree 4 1 3)  ; Expected: 42 + 32 = 25
(sumofbiggerofthree 3 1 4)  ; Expected: 32 + 42 = 25

;; Case 3: c is smallest
(sumofbiggerofthree 4 3 1)  ; Expected: 42 + 32 = 25
(sumofbiggerofthree 3 4 1)  ; Expected: 32 + 42 = 25

;; Edge cases with equal values:
;; Two numbers are equal (and larger)
(sumofbiggerofthree 1 4 4)  ; Expected: 42 + 42 = 32
(sumofbiggerofthree 4 1 4)  ; Expected: 42 + 42 = 32
(sumofbiggerofthree 4 4 1)  ; Expected: 42 + 42 = 32

;; Two numbers are equal (and smaller)
(sumofbiggerofthree 1 1 4)  ; Expected: 12 + 42 = 17
(sumofbiggerofthree 1 4 1)  ; Expected: 12 + 42 = 17
(sumofbiggerofthree 4 1 1)  ; Expected: 42 + 12 = 17

;; All three numbers are equal
(sumofbiggerofthree 3 3 3)  ; Expected: 32 + 32 = 18

;; Additional edge cases:
;; With negative numbers
(sumofbiggerofthree -1 2 3)  ; Expected: 22 + 32 = 13
(sumofbiggerofthree -3 -1 -2) ; Expected: (-1)2 + (-2)2 = 5

;; With zero
(sumofbiggerofthree 0 2 3)   ; Expected: 22 + 32 = 13
(sumofbiggerofthree -1 0 1)  ; Expected: 02 + 12 = 1