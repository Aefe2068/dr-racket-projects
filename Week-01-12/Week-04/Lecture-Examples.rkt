; COMPOSING FUNCTIONS :
; SIMPLE SLOGAN: "Define one function per task"
(define (letter fst lst signature-name)
  (string-append
    (opening fst)
    "\n\n"
    (body fst lst)
    "\n\n"
    (closing signature-name)))
 
(define (opening fst)
  (string-append "Dear " fst ","))
 
(define (body fst lst)
  (string-append
   "We have discovered that all people with the" "\n"
   "last name " lst " have won our lottery. So, " "\n"
   fst ", " "hurry and pick up your prize."))
 
(define (closing signature-name)
  (string-append
   "Sincerely,"
   "\n\n"
   signature-name
   "\n"))

(letter "Matthew" "Fisler" "Felleisen")
(write-file 'stdout (letter "Matt" "Fiss" "Fell"))
(write-file "sample01.txt" (letter "Matt" "Fiss" "Fell"))
(read-file "sample01.txt")

;**********************************************************************************


(write-file "sample02.txt" "212")
(read-file "sample02.txt")



;Purpose: we wish to create a program that converts a temperature measured on a
;Fahrenheit thermometer into a Celsius temperature.
;Contract: C: num--> num
(check-expect (C 212) 100)
(check-expect (C 32) 0)

;(define (C 212) 100)
(define (C f)
  (* 5/9 (- f 32)))

(C 32)
(C -40)



(define (convert in out)
  (write-file out
    (string-append
      (number->string
        (C
          (string->number
            (read-file in))))
      "\n")))


(convert "sample02.txt" 'stdout)
(convert "sample02.txt" "out.dat")

;************************findMax******************************************************
;Purpose: to find the maximum value of two given numbers
;contract:
;findMax: number number --> number
;Examples:
(check-expect (findMax 2 3) 3)
(check-expect (findMax 2 2) 2)
(check-expect (findMax 3 2) 3)
;Function:
(define (findMax num1 num2)
  (cond
  ((>= num1 num2) num1)
  ((< num1 num2) num2)))
;(cond
;((>= num1 num2) num1)
;(else num2)))

;(if (>= num1 num2) num1 num2)
;Test:
(findMax 2 3)
(findMax 12 3)

;************************myAbs******************************************************
;purpose: to find the absolute value of given number
;Contract:
;myAbs: number --> number
;Examples:
(check-expect (myAbs 5) 5)
(check-expect (myAbs -5) 5)
;Function:
(define (myAbs x)
  (cond
  ((> x 0) x)
  ((= x 0) 0)
  ;((zero? x) 0)
  (else (* x -1))))
  ;((< x 0) (* x -1))))
;Test:
(myAbs 0)
(myAbs -1)
(myAbs 1)

;************************mySign******************************************************
;Purpose: to find the sign as a string ("positive", "negative" and "zero") of given number
;Contract:
;mySign: number (x) --> string ("positive", "negative" and "zero)
;Examples:
(check-expect (mySign -1) "negative")
(check-expect (mySign 0) "zero")
(check-expect (mySign 1) "positive")
;Function
(define (mySign x)
  (cond
  ((> x 0) "positive")
  ((= x 0) "zero")
  ((< x 0) "negative")))
;
;   ((negative? x) "negative")
;   ((zero? x) "zero")
;   ((positive x) "positive")))

;Test:
(mySign 10)
(mySign -10)
(mySign 0)

;************************checkStrLen******************************************************
;Purpose: to check the length of given string with given number and produce a boolean value
;Contract:
;checkStrLen: string number --> boolean
;Examples:
(check-expect (checkStrLen "hello" 5) #true)
(check-expect (checkStrLen "hello" 6) #false)
(check-expect (checkStrLen "ali" 3) #true)
;Function:
(define (checkStrLen aStr aNum)
  (cond
  ((= (string-length aStr) aNum) #true)
  (else #false)))
;  (if (= (string-length aStr) aNum) #true #false))

;Test:
(checkStrLen "ayse" 4)
(checkStrLen "ayse" 5)
;************************checkTG******************************************************
;purpose: to assign a letter grade for given numeric term grade
; 90 <= tg <= 100 ---> "A"
; 80 <= tg <= 89 ---> "B"
; 70 <= tg <= 79 ---> "C"
; else ---> "F"

;contract: checkTG: number (tg) ---> string
(check-expect (checkTG 95) "A")
(check-expect (checkTG 85) "B")
(check-expect (checkTG 75) "C")
(check-expect (checkTG 30) "F")
;function header:
;(define (checkTG tg) "A")
;template:
; (define (checkTG tg)
;   (cond
;    ((and (>= x 90)(<= x 100))...)
;    ((and (>= x 80)(<= x 89))...)
;    ((and (>= x 90)(<= x 79))...)
;    (else ...)))

   
   
(define (checkTG tg)
  (cond
   ((and (>= tg 90)(<= tg 100)) "A")
   ((and (>= tg 80)(<= tg 89)) "B")
   ((and (>= tg 70)(<= tg 79)) "C")
   (else "F")))


(define (checkTGv2 tg)
  (cond
   ((>= tg 90)  "A")
   ((>= tg 80) "B")
   ((>= tg 70) "C")
   (else "F")))



(checkTG 95)
(checkTG 85)
(checkTG 75)
(checkTG 65)


(checkTGv2 95)
(checkTGv2 85)
(checkTGv2 75)
(checkTGv2 65)



;************************one?******************************************************

;predicates

(zero? 10)
(zero? 0)


;purpose: to check given number is equal to 1
;contract: one? : number ---> boolean
(check-expect (one? 1) #true)
(check-expect (one? 10) #false)
;function header:
;(define (one? x) #true)
;template:
; (define (one? x)
;   (if (= x 1) ... ...))


;Function:
(define (one? x)
  (if (= x 1) #true #false))

;you can also use as following function
; (define (one? x)
;   (= x 1))


(one? 1)
(one? 2)

