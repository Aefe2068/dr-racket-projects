; Example 1

; Contract: areaOfSphere : number → number
; Purpose: Find area of Sphere which r is given

; Examples:
(check-expect (areaOfSphere 5) 300) 

; Function:

(define (areaOfSphere r)
  (* 4 pi (sqr r)
     ))



; Example 2

; Contract: volumeOfSphere : number → number
; Purpose: Find volume of Sphere which r is given

; Examples:
(check-expect (volumeOfSphere 1) 4) 

; Function:

(define (volumeOfSphere r)
  (* (/ 4 3) 3 (expt r 3)
     ))


; Example 3

(define MYREDBALL (circle 10 "solid" "red"))
(define MYBLUEBALL (circle 20 "solid" "blue"))

(number? (image-width MYREDBALL))
(* (image-width MYREDBALL) (image-height MYREDBALL))
(overlay MYREDBALL MYBLUEBALL)
(overlay/align "left" "top" MYREDBALL MYBLUEBALL)
(overlay/align "left" "top" MYBLUEBALL MYREDBALL)
(image-width (overlay MYREDBALL MYBLUEBALL))

(string-length "cmpe100")

(number->string (string-length "cmpe100"))

(define MYSTR "hello class")

(string-ith MYSTR (- (string-length "cmpe100") 1))
(substring MYSTR 6 (string-length MYSTR))

(define MYSCN (empty-scene 200 200))

(string? MYSCN)


 
