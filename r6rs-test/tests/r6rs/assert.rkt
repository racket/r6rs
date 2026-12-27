#lang racket/base
(require (only-in rnrs/base-6 assert))

;; `assert` returns the value of its (true) expression, and its failure
;; message names the failed expression and the source location of the
;; `assert` form (R6RS 11.14 asks implementations to report the location).

(define (check what ok?)
  (unless ok?
    (error 'assert "check failed: ~a" what)))

(check "a true value is returned" (eqv? (assert 5) 5))
(check "the value of a true test is returned" (equal? (assert (memv 2 '(1 2 3))) '(2 3)))

(define message
  (with-handlers ([exn:fail:contract? exn-message])
    (assert (odd? 4))
    #f))

(check "a false test raises an assertion violation" (string? message))
(check "the message names the expression and the location"
       (regexp-match? #rx"assert[.]rkt:[0-9]+:[0-9]+: assertion failed: [(]odd[?] 4[)]$"
                      message))
