# Brainfuck Web Interpreter

A tiny, in-browser Brainfuck interpreter served via Docker.

## Build and run

```shell
# Build image
docker build -t brainfuck-web .

# Run web interface (open http://localhost:3000)
docker run -p 3000:3000 --rm brainfuck-web

# Run interactive text-to-brainfuck translator
docker run -it --rm brainfuck-web /app/brain.sh
```

## Interactive Text-to-Brainfuck Translator

The `brain.sh` script provides an interactive way to convert text to brainfuck code:

```shell
docker run -it --rm brainfuck-web /app/brain.sh
```

It will prompt you to enter text, and then output the brainfuck code that would print that text.

Example:
```
===================================
Brainfuck Text-to-Code Translator
===================================

Enter text to convert to brainfuck:
Hello
```

Output will be brainfuck code like:
```
++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++.+++++++.+++++++..+++.
```

## Write 'Hello World!'

```bf
++++++++[>++++[>++>+++>+++>+<<<<-]>+>+>->>+[<]<-]>>.>---.+++++++..+++.>>.<-.<.+++.------.--------.>>+.>++.
```

## 20 + 1 = 21 PRINTED AS 21

```bf
++++++[>++++++++<-]>++.>++++++[>++++++++<-]>+.
```

### Full breakdown

```bf
++++++                     Set cell #0 to 6
[                          WHILE cell #0 != 0
    >++++++++              Add 8 to cell #1
    <-                     Decrement cell #0
]                          END WHILE
                           → cell #1 now = 6 × 8 = 48 (ASCII '0')
>++.                       Go to cell #2, add 2 → 2
                           Print cell #2 → ASCII 50 → '2'
>++++++                    Go to cell #3, set to 6
[>++++++++<-]              Multiply cell #3 × 8 → cell #4 = 48 (ASCII '0')
>+                         Go to cell #5, add 1 → 1
.                          Print cell #5 → ASCII 49 → '1'
```

### What it does ? 

1. Builds the ASCII value 48 (the character '0') in two separate cells using a multiplication loop (6 × 8 = 48).
2. Adds 2 to the first '0' → becomes 50 → prints 2
3. Adds 1 to the second '0' → becomes 49 → prints 1
