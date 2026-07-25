.PHONY: test report clean install

PREFIX ?= /usr/local
BIN ?= /bin

jslength: main.c Makefile
	# use the final -std=c23 flag with GCC 14 or later
	gcc -std=c2x -O2 -Wall -Wextra -Wpedantic -DNDEBUG -o $@ $<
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
install: jslength
	# Tips:
	# make -n install PREFIX=/opt
	# sudo make install BIN=/sbin
	install -Dm755 jslength $(PREFIX)$(BIN)/jslength
clean:
	rm -f coverage.txt
	rm -f jslength
	rm -f jslength_test jslength_test-main.gcda jslength_test-main.gcno
	rm -f testdiff.data testexpected.data testoutput.data
