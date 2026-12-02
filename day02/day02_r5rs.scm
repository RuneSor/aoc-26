
;;----- common

(define (color-index c)
  (case c ((#\r) 0) ((#\o) 1) ((#\y) 2) ((#\g) 3) ((#\b) 4) ((#\v) 5) (else #f)))

(define (step pos target)
  (let ((d (modulo (- target pos) 6)))
    (if (= d 0) 6 d)))

;;----- part 1

(define (solve port)
  (let loop ((pos 0) (total 0))
    (let ((c (read-char port)))
      (if (eof-object? c)
          total
          (let ((t (color-index c)))
            (if t
                (loop t (+ total (step pos t)))
                (loop pos total)))))))   ; skip the trailing newline


;;----- part 2

(define (count-colors s)
  (let ((counts (make-vector 6 0)))
    (do ((i 0 (+ i 1))) ((= i (string-length s)) counts)
      (let ((t (color-index (string-ref s i))))
        (if t (vector-set! counts t (+ 1 (vector-ref counts t))))))))

;; best is pos itself (dist 6), then pos-1 (dist 5), ...
(define (best-color counts pos)
  (let loop ((k 0))
    (cond ((= k 6) #f)
          ((> (vector-ref counts (modulo (- pos k) 6)) 0) (modulo (- pos k) 6))
          (else (loop (+ k 1))))))

(define (solve2 s)
  (let ((counts (count-colors s)))
    (let loop ((pos 0) (total 0))
      (let ((t (best-color counts pos)))
        (if (not t)
            total
            (begin
              (vector-set! counts t (- (vector-ref counts t) 1))
              (loop t (+ total (step pos t)))))))))

(define (read-all port)
  (let loop ((acc '()))
    (let ((c (read-char port)))
      (if (eof-object? c) (list->string (reverse acc)) (loop (cons c acc))))))

;;---- run solver and display

(display "part 1: ")
(display (call-with-input-file "input.txt" solve))
(newline)
(display "part 2: ")
(display (solve2 (call-with-input-file "input.txt" read-all)))
