#include <stdio.h>

int main(int argc, char *argv[]) {
  for (int i = 1; i < argc; i++) {
    const unsigned char *p = (unsigned char *)argv[i];
    size_t utf16_words = 0;
    while (*p) {
      /* Not a continuation byte (10xxxxxx) => start of a UTF-8 character */
      if ((*p & 0xC0) != 0x80) {
        utf16_words++;
        /* 11110xxx => character requires a UTF-16 surrogate pair */
        if ((*p & 0xF8) == 0xF0)
          utf16_words++;
      }
      p++;
    }
    printf("%zu\n", utf16_words);
  }
}
