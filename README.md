# jslength

[![codecov](https://codecov.io/gh/michurin/jslength/graph/badge.svg?token=DESOQX4KQ7)](https://codecov.io/gh/michurin/jslength)

A tiny command-line utility that reports the length of a string exactly like JavaScript does.

Unlike tools that count Unicode code points or grapheme clusters,
`jslength` returns the number of UTF-16 code units,
which is the value of JavaScript's `String.prototype.length`.

This behavior may seem strange, but that's how JavaScript works.

```
$ node -p '["hello", "😀", "🇨🇾"].map(x=>`"${x}".length = ${x.length}`).join("\n")'
"hello".length = 5
"😀".length = 2
"🇨🇾".length = 4
```

JavaScript strings are encoded as UTF-16, and `String.prototype.length` counts UTF-16 code units rather than Unicode characters.

`jslength` mimics this behavior:

```
$ jslength "Hello"
5

$ jslength "😀"
2

$ jslength "🇨🇾"
4

$ jslength "Hello" "😀" "🇨🇾"
5
2
4
```

This tool is useful when you need to reproduce JavaScript's behavior outside of a JavaScript runtime.
Useful for testing, mocking, automation, and similar tasks.

**Build:**

```sh
make
```

**Run tests** (for contributors):

```sh
make test
```

You can also check HTML code coverage report and clean up sources:

```sh
make report
make clean
```
