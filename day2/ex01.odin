#+feature dynamic-literals
package main

import "core:fmt"
import "core:os"
import "core:strings"

main :: proc() {
    cmd_pos := map[byte]int{'r'=0, 'o'=1, 'y'=2, 'g'=3, 'b'=4, 'v'=5}

    data, err := os.read_entire_file("input.txt", context.allocator)
    if err != nil {
        fmt.println(err)
        os.exit(1)
    }
    // trim data if neccesary
    if data[len(data)-1] == '\n' {
        data = data[:len(data)-1]
    }

    distance := 0
    for cmd in data {
        pos := distance % 6
        next_pos := cmd_pos[cmd]
        
        if pos >= cmd_pos[cmd] {
            next_pos += 6
        }
        distance += next_pos - pos
    }

    fmt.println(distance);
}