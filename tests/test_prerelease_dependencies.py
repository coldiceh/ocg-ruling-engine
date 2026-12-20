"""Regression checks for the advisory pre-release dependency list in upstream-sync."""
import unittest

from build import upstream


class PrereleaseDependencies(unittest.TestCase):
    def missing(self, script):
        files = {"script/utility.lua": b"function Auxiliary.Existing() end\nProvided = {}",
                 "script/c1.lua": script.encode()}
        return upstream.missing_globals(files, ["c1.lua"]).get("c1.lua", [])

    def test_optional_table_inside_nested_blocks(self):
        self.assertEqual(self.missing("""
            if FusionSpell then
                function s.fuse()
                    if x then do something() end else something_else() end
                    return FusionSpell.CreateSummonEffect(c)
                end
            else
                local e = Effect.CreateEffect(c)
                aux.Existing()
            end
        """), [])

    def test_guard_does_not_hide_other_calls(self):
        self.assertEqual(self.missing("FusionSpell.CreateSummonEffect(c)"), ["FusionSpell"])
        for script in ("if Lib then Lib.use() end Lib.use()",
                       "Lib.use() if Lib then Lib.use() end",
                       "if Lib then ok() else Lib.use() end",
                       "if Lib then ok() elseif Lib.use() then ok() end",
                       "if Other then Lib.use() end",
                       "if Lib then repeat f() until ok() end Lib.use()",
                       "if Lib or override then Lib.use() end"):
            with self.subTest(script=script):
                self.assertEqual(self.missing(script), ["Lib"])

    def test_comments_and_strings_do_not_change_guard_scope(self):
        self.assertEqual(self.missing(r"""
            -- if Missing then
            Missing.call()
            if Optional then
                local x = "end \" Wrong.call()" .. 'else'
                --[=[ end Ignored.call() ]=]
                local y = [[end Other.call()]]
                Optional.call()
            end
        """), ["Missing"])

    def test_unknown_dependencies_in_fallback_are_still_reported(self):
        self.assertEqual(self.missing("""
            if First then First.new()
            elseif Second then Second.new()
            else Provided.use() NotProvided.call() aux.Needed() end
        """), ["Needed", "NotProvided"])

    def test_summary_is_advisory(self):
        self.assertEqual(upstream.dependency_section({}, {}), [])
        summary = "\n".join(upstream.dependency_section({"c1.lua": ["Missing"]}, {1: "示例"}))
        for word in ("静态", "示例", "c1.lua", "Missing"):
            self.assertIn(word, summary)
        self.assertNotIn("跑不起来", summary)
        self.assertNotIn("会报错", summary)
