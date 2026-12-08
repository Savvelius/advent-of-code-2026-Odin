package main

import "core:fmt"
import "core:os"
import "core:strings"
import "core:strconv"

main :: proc() {
    data, err := os.read_entire_file("input.txt", context.allocator);
    if err != nil {
        fmt.println(err);
        os.exit(1);
    }
    str_data := string(data);
    str_data = strings.trim(str_data, "\n ");
    str_nums := strings.split(str_data, "\n");
    delete(str_data);
    
    // all numbers have only 3 digits
    freqs := [1000]int{};
    for str_num in str_nums {
        num, ok := strconv.parse_int(str_num);
        if !ok {
            fmt.println("unable to convert ", str_num);
            os.exit(1);
        }
        freqs[num] += 1;
    }

    freqs[0] = 1000;
    top1, top2, top3 := 0, 0, 0;
    for freq, n in freqs {
        if freq == 0 {
            continue;
        }
        if freq < freqs[top1] {
            top2 = min(top2, top1);
            top1 = n;
        } else if freq < freqs[top2] {
            top3 = min(top3, top2);
            top2 = n;
        } else if freq < freqs[top3] {
            top3 = n;
        }
    }

    fmt.println(freqs[top1], freqs[top2], freqs[top3]);
    fmt.println(top1, top2, top3);
    fmt.println(top1 * top2 * top3);
}