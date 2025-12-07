use std::{
    fs::{self},
    io::Write,
};

use regex::Regex;

fn main() {
    let g = fs::read_to_string("../gen/gen.txt").expect("failed to read");
    let re = Regex::new(
        r#"(?m)^-#\s+(?:[^<\n]*[^|\s][^<\n]*<.*>|.*<a?:[A-Za-z0-9_]+:\d+>.*[^|\s].*|.*<[^:>]+>.*|.*<[^>]*$|[^<\n]+)$"#,
    ).unwrap();

    let mut file = fs::OpenOptions::new()
        .write(true)
        .truncate(true)
        .create(true)
        .open("../gen/rs_gen.txt")
        .unwrap();

    for i in g.lines() {
        let res = re.is_match(i);
        writeln!(file, "{res}").unwrap();
    }
}
