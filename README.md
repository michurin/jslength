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

## Build

```sh
make
```

## Install

```sh
sudo make install
```

Customization:

```sh
sudo make install PREFIX=/opt
sudo make install BIN=/sbin
```

## Run tests and development

```sh
make test
```

You can also check HTML code coverage report and clean up sources:

```sh
make report
make clean
```

## Known issues

`jslength` assumes that its input is valid UTF-8. The implementation does not validate UTF-8 input.

If the input contains invalid UTF-8 sequences, the result is undefined and may not correspond to JavaScript's `String.prototype.length`.

In other words, `jslength` expects valid UTF-8 input and does not attempt to detect or recover from malformed encoding.
