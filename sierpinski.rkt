;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname sierpinski) (read-case-sensitive #t) (teachpacks ((lib "draw.rkt" "teachpack" "htdp"))) (htdp-settings #(#t constructor repeating-decimal #f #t none #f ((lib "draw.rkt" "teachpack" "htdp")) #f)))
;; sierpinski : posn posn posn  ->  true
;; to draw a Sierpinski triangle down at a, b, and c,
;; assuming it is large enough
(define (sierpinski a b c)
  (cond
    [(too-small? a b c) true]
    [else 
      (local ((define a-b (mid-point a b))
	      (define b-c (mid-point b c))
	      (define c-a (mid-point a c)))
	(and
	  (draw-triangle a b c)
	  (sierpinski a a-b c-a)
	  (sierpinski b a-b b-c)
	  (sierpinski c c-a b-c)))]))

;; mid-point : posn posn  ->  posn
;; to compute the mid-point between a-posn and b-posn
(define (mid-point a-posn b-posn)
  (make-posn
    (mid (posn-x a-posn) (posn-x b-posn))
    (mid (posn-y a-posn) (posn-y b-posn))))

;; mid : number number  ->  number
;; to compute the average of x and y
(define (mid x y)
  (/ (+ x y) 2))

;; draw-triangle : posn posn posn -> true
;; to draw a triangle with endpoints a, b, and c
(define (draw-triangle a b c)
  (and (draw-solid-line a b COLOR)
       (draw-solid-line b c COLOR)
       (draw-solid-line c a COLOR)))

;; too-small? : posn posn posn -> boolean
;; to determine if a triangle with endpoints a, b, and c
;; is too small to draw
(define (too-small? a b c)
  (< (distance a b) MINIMUM))

;; distance : posn posn -> number
;; to calculate the distance between two points a and b
(define (distance a b)
  (sqrt
   (+
    (expt (- (posn-x b) (posn-x a)) 2)
    (expt (- (posn-y b) (posn-y a)) 2))))


;; circle-pt : number -> posn
;; to compute a position on the circle with CENTER
;; and RADIUS
(define (circle-pt factor)
  (make-posn (+ (posn-x CENTER) (* (cos (factor-to-radians factor)) RADIUS))
             (+ (posn-y CENTER) (* (sin (factor-to-radians factor)) RADIUS))))

;; factor-to-radians : number -> number
;; to convert a-factor into a measurement in radians
(define (factor-to-radians a-factor)
  (* (* 2 pi) a-factor))


(define CENTER (make-posn 300 345))
(define RADIUS 300)

(define COLOR 'blue)
(define MINIMUM 5)

(define A (circle-pt 30/360))
(define B (circle-pt 150/360))
(define C (circle-pt 270/360))

(start 600 600)
(sierpinski A B C)