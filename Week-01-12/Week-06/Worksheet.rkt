; Worksheet 1:

(define (sierpinski n)
  (cond
    [(= n 0) (triangle 10 "solid" "red")]
    [else
     (above (sierpinski (- n 1))
            (beside (sierpinski (- n 1)) 
                    (sierpinski (- n 1))))]))

(sierpinski 5)

; Worksheet 2:

(define (countLetter s c)
  (cond
    [(string=? s "") 0]
    [(string=? (substring s 0 1) c)
     (+ 1 (countLetter (substring s 1) c))]
    [else
     (countLetter (substring s 1) c)]))

(countLetter "banana" "a")

(countLetter "racket" "z")
