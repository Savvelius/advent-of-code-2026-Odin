#+feature dynamic-literals
package main

import "core:fmt"
import "core:os"

pattern := "roygbv"
cmd_pos := map[byte]int{'r'=0, 'o'=1, 'y'=2, 'g'=3, 'b'=4, 'v'=5}

calc_distance :: proc(from : byte, to : byte) -> int {
    pos := cmd_pos[from]
    next_pos := cmd_pos[to]

    if pos >= next_pos {
        next_pos += 6
    }

    return next_pos - pos
}

main :: proc() {
    cmd_count := map[byte]int{'r'=0, 'o'=0, 'y'=0, 'g'=0, 'b'=0, 'v'=0}

    data, err := os.read_entire_file("input.txt", context.allocator)
    if err != nil {
        fmt.println(err)
        os.exit(1)
    }
    if data[len(data)-1] == '\n' {
        data = data[:len(data)-1]
    }

    for cmd in data {
        cmd_count[cmd] += 1
    }

    distance := cmd_count['r'] * 6
    cmd_count['r'] = 0
    cur_cmd : byte = 'r'

    #reverse for cmd in pattern {
        cmd := byte(cmd)
        if cmd_count[cmd] == 0 {
            continue
        }

        distance += calc_distance(cur_cmd, cmd)
        distance += 6 * (cmd_count[cmd] - 1)
        cur_cmd = cmd
    }

    fmt.println(distance)
}