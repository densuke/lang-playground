(sb-ext:save-lisp-and-die "/tmp/hello"
  :executable t
  :toplevel (lambda () (load "/work/hello.lisp") (sb-ext:exit)))
