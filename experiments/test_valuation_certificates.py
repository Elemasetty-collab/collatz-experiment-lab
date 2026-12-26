"""Check the modulus, offset bounds and endpoint descent certificates."""

import unittest
from collections import defaultdict

from experiments.valuation_certificates import certify, compositions, offset_bounds, trace


class ValuationCertificateTests(unittest.TestCase):
    def test_every_odd_residue_through_valuation_budget(self):
        cap = 16
        common_modulus = 1 << (cap + 1)
        observed = defaultdict(list)
        for start in range(1, common_modulus, 2):
            value = start
            remaining = cap
            word = ()
            while remaining:
                numerator = 3 * value + 1
                exponent = 0
                while numerator % 2 == 0:
                    numerator //= 2
                    exponent += 1
                if exponent > remaining:
                    break
                remaining -= exponent
                word = (*word, exponent)
                value = numerator
                observed[word].append(start)

        expected = {word for total in range(1, cap + 1) for word in compositions(total)}
        self.assertEqual(set(observed), expected)
        for word in expected:
            cert = certify(word)
            self.assertEqual(observed[word], list(range(cert.residue, common_modulus, cert.modulus)))

    def test_sharp_offset_bounds(self):
        observed = defaultdict(list)
        for total in range(1, 10):
            for word in compositions(total):
                cert = certify(word)
                explicit_sum = sum(3**(len(word) - 1 - j) * (1 << sum(word[:j]))
                                   for j in range(len(word)))
                self.assertEqual(cert.offset, explicit_sum)
                observed[len(word), total].append(cert.offset)
        for pair, offsets in observed.items():
            self.assertEqual(offset_bounds(*pair), (min(offsets), max(offsets)))

    def test_additive_term_can_defeat_endpoint_contraction(self):
        word, values = trace(165, 17)
        cert = certify(word)
        self.assertEqual((values[1], values[-1], cert.total), (31, 167, 27))
        self.assertGreater(cert.difference, 0)
        self.assertEqual(cert.residue, 165)
        self.assertLess(165, cert.threshold)
        first = cert.first_start_at_least(cert.threshold)
        self.assertEqual(first, 165 + (1 << 28))
        actual_word, later = trace(first, 17)
        self.assertEqual(actual_word, word)
        self.assertLess(later[-1], first)

    def test_orbit_from_27_requires_the_final_odd_quotient(self):
        word, values = trace(27, 37)
        cert = certify(word)
        self.assertEqual((cert.residue, cert.modulus, values[-1]), (27, 1 << 60, 23))
        self.assertEqual(trace(27 + cert.modulus, 37)[0], word)
        self.assertNotEqual(trace(27 + cert.denominator, 37)[0], word)

    def test_fixed_point_and_noncontractive_word(self):
        self.assertEqual(certify((2,)).first_start_at_least(2), 9)
        self.assertIsNone(certify((1,)).threshold)
        with self.assertRaises(ValueError):
            certify((1, 0))


if __name__ == "__main__":
    unittest.main()
