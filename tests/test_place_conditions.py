"""Written places "fzone" / "pzone" against the places the core reports (review 2026-12-02).

The core reports the field zone as spell/trap zone sequence 5 and the pendulum zones as spell/trap zone
sequences 0 and 4 (master rule 4 and later). A step or probe that wrote from "fzone" never matched the
field spell before; the replay is frozen in tests/frozen/regression/R23.json."""
import unittest

from ocgrepro.harness import _fits, _place_condition, _place_fits


class PlaceConditionTest(unittest.TestCase):
    def test_field_zone_is_spell_trap_sequence_5(self):
        self.assertEqual(_place_condition({"from": "fzone"}), ("szone", 5))
        self.assertTrue(_place_fits({"from": "szone", "seq": 5}, {"from": "fzone"}))
        self.assertFalse(_place_fits({"from": "szone", "seq": 2}, {"from": "fzone"}))

    def test_pendulum_zones_are_spell_trap_sequences_0_and_4(self):
        self.assertEqual(_place_condition({"from": "pzone"}), ("szone", (0, 4)))
        self.assertEqual(_place_condition({"from": "pzone", "seq": 1}), ("szone", 4))
        self.assertTrue(_place_fits({"from": "szone", "seq": 4}, {"from": "pzone"}))
        self.assertTrue(_place_fits({"from": "szone", "seq": 0}, {"from": "pzone", "seq": 0}))
        self.assertFalse(_place_fits({"from": "szone", "seq": 0}, {"from": "pzone", "seq": 1}))
        self.assertFalse(_place_fits({"from": "szone", "seq": 2}, {"from": "pzone"}))
        self.assertFalse(_place_fits({"from": "szone", "seq": 4}, {"from": "pzone", "seq": 2}))

    def test_other_places_are_compared_as_written(self):
        self.assertTrue(_place_fits({"from": "mzone", "seq": 1}, {"from": "mzone"}))
        self.assertFalse(_place_fits({"from": "mzone", "seq": 1}, {"from": "mzone", "seq": 2}))
        self.assertTrue(_place_fits({"from": "hand", "seq": 3}, {}))

    def test_an_activation_option_in_the_field_zone_fits_a_fzone_step(self):
        option = {"id": 0, "card": 56725612, "controller": 0, "from": "szone", "seq": 5, "cmd": "chain", "desc": 907609793}
        self.assertEqual(_fits(option, {"card": 56725612, "from": "fzone"}), "yes")


if __name__ == "__main__":
    unittest.main()
