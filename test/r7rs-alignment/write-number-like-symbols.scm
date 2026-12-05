(import (scheme base) (scheme write))
(for-each (lambda (s) (write s) (write-string " "))
          (list '|+i| '|-i| '|+inf.0| '|-NaN.0| '|+inf.0i| '|2| '|+3| '|-.4| '|+.| '|| '|.5|
                '|a| '+ '- '... '-> '|+a| '|-@x| '|+.a| '|..|))
(newline)
(display '|+i|)
(newline)
