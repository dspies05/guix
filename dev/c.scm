(define-module (devel c)
  #:use-module (gnu)
  #:export (%c-dev-packages))

(define %c-dev-packages
  (list bison
        flex
        bear
        gcc-toolchain
        gnumake
        pkg-config
        clang-tools))

