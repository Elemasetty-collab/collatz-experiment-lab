"""Regression checks for the public search comparison."""

import unittest

from experiments.compare_descent_search import certified_by_budget
from experiments.run_collatz_experiments import calculate
from experiments.run_descent_search import evaluate_prefixes


class DescentSearchTests(unittest.TestCase):
    def test_public_comparison(self):
        standard = certified_by_budget(20, None, halving_first=False)
        halving = certified_by_budget(20, None, halving_first=True)
        self.assertEqual((len(standard), len(halving)), (63_462, 63_462))
        self.assertEqual((standard[50_000], halving[50_000]), (495_868, 496_960))
        self.assertEqual((standard[-1], halving[-1]), (496_960, 496_960))
        self.assertEqual((standard.index(496_960), halving.index(496_960)), (63_214, 38_407))

    def test_full_search_orders_find_the_same_exact_certificates(self):
        sets = []
        for halving_first in (False, True):
            certificates = set()
            for check in evaluate_prefixes(12, halving_first=halving_first):
                if check.margin <= 0:
                    continue
                modulus = 1 << check.depth
                certificates.add((check.prefix.residue, modulus))
                for start in (check.least_start, check.least_start + modulus):
                    # Use the original map with the implied number of original steps.
                    value = start
                    for _ in range(check.depth + check.prefix.odd_steps):
                        value = value // 2 if value % 2 == 0 else 3 * value + 1
                    self.assertLess(value, start)
                    self.assertEqual(value * modulus, check.prefix.multiplier * start + check.prefix.offset)
            sets.append(certificates)
        self.assertEqual(sets[0], sets[1])
        self.assertEqual(len(sets[0]), 56)

    def test_original_map_distinguishes_descent_and_reaching_one(self):
        capped = calculate(28, 1)
        self.assertEqual((capped.first_descent, capped.time_to_one), (1, None))
        completed = calculate(27, 2_000)
        self.assertEqual((completed.first_descent, completed.time_to_one, completed.peak), (96, 111, 9_232))


if __name__ == "__main__":
    unittest.main()
