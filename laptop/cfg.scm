(define-module (laptop cfg)
  #:use-module (gnu)
  #:export (%laptop-services))

(define %laptop-services
  (list (service libinput-service-type)))

