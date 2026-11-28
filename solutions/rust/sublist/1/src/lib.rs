#[derive(Debug, PartialEq, Eq)]
pub enum Comparison {
    Equal,
    Sublist,
    Superlist,
    Unequal,
}

pub fn sublist<T: PartialEq>(first_list: &[T], second_list: &[T]) -> Comparison {
    if first_list == second_list {
        Comparison::Equal
    }
    else if first_list.len() < second_list.len() {
        seek_sublist(first_list, second_list, Comparison::Sublist)
    }
    else if first_list.len() > second_list.len() {
        seek_sublist(second_list, first_list, Comparison::Superlist)
    }
    else {
        Comparison::Unequal
    }
}

fn seek_sublist<T: PartialEq>(shorter: &[T], longer: &[T], result: Comparison) -> Comparison {
    if shorter.is_empty() {
        result
    }
    else if longer.windows(shorter.len()).any(|s| s == shorter) {
        result
    }
    else {
        Comparison::Unequal
    }
}
