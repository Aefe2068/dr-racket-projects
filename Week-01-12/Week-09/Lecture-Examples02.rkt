;Data Definition:
;listOfNames is one of
;'()
;(cons string listOfNames)
;             (cons string listOfNames)
;                           (cons string listOfNames)
;                                           '()

;constructor
(cons "ali" (cons "veli" '()))
(define l1 (list "veli" "ali" "ayse" "tuuba" "mehmet"))
(define l2 (list "veli" "tuuba"))
(define l3 (cons "ayse" (cons "tuuba" (cons "ali" empty))))
(define l4 '("ali" "veli" "ayse")) ;(list "ali" "veli" "ayse")

;selector
(first l1) ;"veli"
(rest l1) ; (list "ali" "ayse" "tuuba" "mehmet")
(rest l2) ; (list "tuuba")

(first l1) ;"veli" 
(first (rest l1)) ;"ali"
(first (rest (rest l1))) ;"ayse"
(first (rest (rest (rest l1)))) ;"tuuba"
(first (rest (rest (rest (rest l1))))) ;"mehmet"



;predicator;
(cons? l1)    ;#true
(list? l1)    ;#true
(cons? "ali") ;#false
(list? l3) ;#true
(cons? l3) ;#true


;findName: listOfNames -> Boolean
; determines whether "ali" occurs on alon
;(define (findName alon) #true)
;Examples:
(check-expect (findName l1) #true)
(check-expect (findName l2) #false)
(check-expect (findName l3) #true)

;Template:
; (define (findName alon)
; (cond
; ((empty? alon) ....)
; ((string=? (first alon) "ali") ....)
; (else (findName (rest alon))....)))


;Functions:
(define (findName alon)
(cond
((empty? alon) #false)
((string=? (first alon) "ali") #true)
(else (findName (rest alon)))))


(findName l1)
; ;(define l1 (list "veli" "ali" "ayse" "tuuba" "mehmet"))
; (findName l1)
; (findName (list "ali" "ayse" "tuuba" "mehmet"))
; #true


; ;(define l2 (list "veli" "tuuba"))
; (findName l2)
; (findName (list "tuuba"))
; (findName (list))
; #false


(findName l3)

;**********************************************************************

; findNameV2: listOfNames name -> Boolean
; determines whether given name occurs on alon
;(define (findNameV2 alon name) #true)
(check-expect (findNameV2 l1 "ali") #true)
(check-expect (findNameV2 l2 "ali" ) #false)
(check-expect (findNameV2 l2 "ayse") #false)

; (define (findNameV2 alon name)
; (cond
; ((empty? alon) ....)
; ((= (first alon) name) ....)
; (else (find (rest alon))....)))


(define (findNameV2 alon name)
(cond
((empty? alon) #false)
((string=? (first alon) name) #true)
(else (findNameV2 (rest alon) name))))


(findNameV2 l1 "ali")
(findNameV2 l2 "veli")
(findNameV2 l3 "ayse")

;**********************************************************************

;LON is one of
;'()
;(cons number LON)

;Constructor:
(define nl1 (list 10 20 30 40))
(define nl2 (list 15 2 35 4))

;Selectors:
(first nl1) ;10
(first (rest nl2)) ;2
(rest nl2) ; (list 2 35 4)

;Predicator:
(list? nl1) ;#true

;findNum: LON number --> boolean
;purpose: whether the given number is in list or not
;(define (findNum alon num) #true)
(check-expect (findNum (list) 0) #false)
(check-expect (findNum (list 1 2 3) 4) #false)
(check-expect (findNum (list 1 2 3) 1) #true)
(check-expect (findNum (list 1 2 3) 3) #true)

;template:
; (define (findNum inlist what)
;         (cond
;             ((empty? inlist) ...)
;             ((= (first inlist) what) ...)
;             (else (findNum (rest inlist) what)...)))


(define (findNum inlist what)
        (cond
            ((empty? inlist) #false)
            ((= (first inlist) what) #true)
            (else (findNum (rest inlist) what))))


(findNum nl1 10)
(findNum nl2 10)

;****************************************************************
; howMany: listOfNames -> Number
; determines how many strings are on alos

;(define l1 (list "veli" "ali" "ayse" "tuuba" "mehmet"))

(check-expect (howMany l1) 5)
(check-expect (howMany l2) 2)

; (define (howMany alos)
;   (cond
;     [(empty? alos) ...]
;     [else
;      (... (first alos) ...
;       ... (howMany (rest alos)) ...)]))


(define (howMany alos)
  (cond
    [(empty? alos) 0]
    [else (+ 1 (howMany (rest alos)))]))

; (howMany (list "veli" "ali" "ayse" "tuuba" "mehmet"))
; (+ 1 (howMany (list "ali" "ayse" "tuuba" "mehmet")))
;      (+ 1 (howMany (list "ayse" "tuuba" "mehmet")))
;           (+ 1 (howMany (list "tuuba" "mehmet")))
;                (+ 1 (howMany (list "mehmet")))
;                     (+ 1 (howMany (list)))
;                               0)))))

;*****************************************************************
;(list 1 2 3) --> 6
;(list) --> 0
;sum: lon ---> number
;purpose: to sum the numbers in the list


(check-expect (sum nl1) 100)
(check-expect (sum (list 1 2 3)) 6)
(check-expect (sum (list 100 12 3)) 115)


;Template:
; (define (sum list)
;         (cond 
;             ((empty? list) ...)
;             ((empty? (rest list)) ...)
;             (else ....(first list) ...(sum (rest list))...))))

;Function:
(define (sum alon)
        (cond 
            ((empty? alon) 0)
            ((empty? (rest alon)) (first alon))
            (else (+ (first alon) (sum (rest alon))))))
;Test:
(sum (list 1 2 3))

; (+ 1 (sum (list 2 3)))
;      (+ 2 (sum (list 3)))
;               3)))


; (sum (list 25 5 10 5))
; (+ 25 (sum (list 5 10 5)))
;       (+ 5 (sum (list 10 5)))
;            (+ 10 (sum (list 5)))
;                     5)))


;*****************************************************************

;sqrList: lon--->lon
;purpose: to find the sqaure of each element and construct a list
(check-expect (sqrList (list 1 2 3)) (list 1 4 9))
(check-expect (sqrList (list 1 1 1 1)) (list 1 1 1 1))


; (define (sqrList alon)
;         (cond 
;             ((empty? alon) ...)
;             ((empty? (rest alon)) ...)
;             (else (cons.(first alon) ...(sqrList (rest alon))...))))



(define (sqrList alon)
(cond
((empty? alon) '())
;((empty? (rest alon)) (cons (first alon) '()))
(else (cons (sqr (first alon)) (sqrList (rest alon))))))

(sqrList (list 1 2 2 3 4 5))
(sqrList (list 10 12 2 13))

; (sqrList (list 1 2 2 3 4))
; (cons 1 (sqrList (list 2 2 3 4)))
;         (cons 4 (sqrList (list 2 3 4)))
;                 (cons 4 (sqrList (list 3 4)))
;                          (cons 9 (sqrList (list 4)))
;                                   (cons 16 (sqrList (list)))
;                                               '())))














;************************************************************************
(define-struct STD (name gpa))
;STD is structure like
;(make-STD string number)

;constructor
(define s1 (make-STD "ali" 3.0))
(define s2 (make-STD "veli" 4.0))

;selector
(STD-name s1)
(STD-gpa s2)

;predicate
(STD? s1)

;lstd can be one of
;empty
;(cons STD lstd)

;constructor
(define ls1 (list s1 s2))
(define ls2 (cons s1 (cons s2 '())))
(define ls3 (list (make-STD "tuuba" 2.0)))
(define ls41 (list (make-STD "tuuba" 2.0) (make-STD "mehmet" 1.75) s2))

;selector
(first ls1) ;s1 = (make-STD "ali" 3.0)
(rest ls1)  ; (list s2)
(STD-name (first ls1))  ;"ali"
(rest ls41) ; (list (make-STD "mehmet" 1.75) s2)
(first (rest ls41)) ; (make-STD "mehmet" 1.75)
(STD-gpa (first (rest ls41))) ;1.75
(STD-name (first (rest ls41))) ;"mehmet"
(string-length (STD-name (first (rest ls41)))) ; 6
(> (STD-gpa (first (rest ls41))) 2.0) ;#false


;predicate
(STD? ls1) ;#false
(cons? ls1) ;#true
(cons? s1) ;#false



;contract: sumGPA: lstd -->  number
;purpose : to sum gpa of students
(check-expect (sumGPA ls1) 7.0)



;template:
; (define (sumGPA lstd)
;   (cond
;   ((empty? lstd) ...)
;   (else (... (STD-gpa (first lstd))... (sumGPA (rest lstd))...))))

(define (sumGPA lstd)
  (cond
  ((empty? lstd) 0)
  (else (+ (STD-gpa (first lstd)) (sumGPA (rest lstd))))))


(sumGPA (list (make-STD "ali" 3) (make-STD "veli" 2)))
(sumGPA ls1)

(define l5 (list (make-STD "ali" 3) (make-STD "veli" 2) (make-STD "ali" 5)))


