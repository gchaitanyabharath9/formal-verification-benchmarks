pub fn within_cap(spent: u64, cost: u64, cap: u64) -> bool {
    spent.checked_add(cost).is_some_and(|total| total <= cap)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn cap_check_works() {
        assert!(within_cap(10, 20, 30));
        assert!(!within_cap(20, 20, 30));
    }
}

#[cfg(kani)]
mod proofs {
    use super::*;

    #[kani::proof]
    fn no_overflow_in_cap() {
        let s: u64 = kani::any();
        let c: u64 = kani::any();
        let cap: u64 = kani::any();
        if within_cap(s, c, cap) {
            assert!(s <= cap);
        }
    }
}
