use std::collections::HashMap;
use std::fs::File;
use std::io::{BufRead, BufReader};
use std::path::Path;
use std::str::FromStr;

fn handle_file(filename: impl AsRef<Path>) -> Vec<String> {
	let file = File::open(filename).expect("no such file");
	let buf = BufReader::new(file);
	buf.lines().map(|l| l.expect("couldn't parse line")).collect()
}

fn count<I>(it: I) -> HashMap<I::Item, usize>
where
	I: IntoIterator,
	I::Item: Eq + core::hash::Hash,
{
	let mut result = HashMap::new();
	for item in it {
		*result.entry(item).or_insert(0) += 1;
	}
	result
}

fn main() {
	let numbers_str = handle_file("input.txt");
	let numbers: Vec<i32> = numbers_str.iter().map(|v| FromStr::from_str(v).expect("couldn't convert to i32")).collect();

	let counter = count(numbers);
	let mut entries: Vec<(i32, usize)> = counter.into_iter().collect();
	entries.sort_by_key(|&(_, c)| std::cmp::Reverse(c));

	let top: Vec<(i32, usize)> = entries[..3].to_vec();
	println!(
		"{}: {} ; {}: {} ; {}: {}",
		top[0].0, top[0].1, top[1].0, top[1].1, top[2].0, top[2].1
	);
	let product: i32 = top.iter().map(|&(n, _)| n).product();
	println!("{}", product);

	let bottom: Vec<(i32, usize)> = entries[entries.len() - 3..].to_vec();
	println!(
		"{}: {} ; {}: {} ; {}: {}",
		bottom[0].0, bottom[0].1, bottom[1].0, bottom[1].1, bottom[2].0, bottom[2].1
	);
	let product: i32 = bottom.iter().map(|&(n, _)| n).product();
	println!("{}", product);
}
