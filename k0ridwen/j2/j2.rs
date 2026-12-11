use std::fs;

fn get_pos(c: u8) -> i32 {
    match c {
        b'r' => 0,
        b'o' => 1,
        b'y' => 2,
        b'g' => 3,
        b'b' => 4,
        b'd' => 5,
        _ => -1,
    }
}

fn main() {
    let content = fs::read("input.txt").expect("cannot read input.txt");
    let file_size = content.len() as i64;

    let mut total = ((get_pos(content[0]) - get_pos(b'r')) % 6 + 6) % 6;
    for i in 1..content.len() {
        let d = get_pos(content[i]) - get_pos(content[i - 1]);
        total += if d != 0 { (d % 6 + 6) % 6 } else { 6 };
    }

    // p1
    println!("{}", total);

    // p2
    println!("{}", file_size * 6 - 5);
}
