.PHONY: test report

jslength: main.c Makefile
	gcc -std=c23 -O2 -Wall -Wextra -Wpedantic -DNDEBUG -o $@ $<
jslength_test: main.c Makefile
	gcc --coverage -O0 -g -o $@ $<
testoutput.data: jslength_test Makefile
	./$< 'a' '🔥' '🇨🇾' 'a🔥a' '🔥a🔥' >$@
testexpected.data: Makefile
	(echo 1; echo 2; echo 4; echo 4; echo 5) >$@
testdiff.data: testoutput.data testexpected.data
	diff $+ >$@
coverage.txt: testdiff.data
	lcov --capture --directory . --output-file coverage.txt
coverage-html/index.html: coverage.txt
	genhtml $< --output-directory coverage-html

report: coverage-html/index.html
test: coverage.txt
