;; Advent of Code - Day 1: Dusty Shed (pure R5RS)

(define input-file "input.txt")

(define (read-ids port)
  ;; `read` skips whitespace/newlines and returns each number.
  (let loop ((acc '()))
    (let ((x (read port)))
      (if (eof-object? x)
          (reverse acc)
          (loop (cons x acc))))))

(define (count-ids ids)
  ;; Association list ((id . count) ...).
  (let loop ((ids ids) (counts '()))
    (if (null? ids)
        counts
        (let ((entry (assv (car ids) counts)))
          (if entry
              (begin (set-cdr! entry (+ (cdr entry) 1))
                     (loop (cdr ids) counts))
              (loop (cdr ids) (cons (cons (car ids) 1) counts)))))))

(define (insert-by before? pair sorted)
  ;; Insert pair into sorted list; before? compares two counts.
  (cond ((null? sorted) (list pair))
        ((before? (cdr pair) (cdr (car sorted))) (cons pair sorted))
        (else (cons (car sorted) (insert-by before? pair (cdr sorted))))))

(define (sort-by-count before? counts)
  ;; before? = > gives most common first, < gives least common first.
  (let loop ((xs counts) (acc '()))
    (if (null? xs) acc (loop (cdr xs) (insert-by before? (car xs) acc)))))

(define (first-n lst n)
  (if (or (= n 0) (null? lst))
      '()
      (cons (car lst) (first-n (cdr lst) (- n 1)))))

(define (report label three)
  (display label) (display " (id . count): ") (write three) (newline)
  (display "  product: ") (display (apply * (map car three))) (newline))

(define (solve filename)
  (let ((counts (count-ids (call-with-input-file filename read-ids))))
    (report "Part 1, most common"  (first-n (sort-by-count > counts) 3))
    (report "Part 2, least common" (first-n (sort-by-count < counts) 3))))

(solve input-file)