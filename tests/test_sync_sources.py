"""Offline checks of the URLs and checkout settings used for upstream sync."""
import tempfile
import unittest
from unittest.mock import patch

from build import sync


class SyncSources(unittest.TestCase):
    def test_remote_and_compare_urls(self):
        for repo in ("pre-release-database-cdb", "ygopro-database"):
            url = f"https://code.moenext.com/mycard/{repo}"
            with self.subTest(repo=repo), patch.object(sync, "net", return_value="abc\trefs/heads/master\n") as net:
                self.assertEqual(sync.ls_remote(url, "refs/heads/master"), "abc")
                net.assert_called_once_with("git", "ls-remote", url + ".git", "refs/heads/master")
                self.assertEqual(sync.git_url(url + ".git/"), url + ".git")
                self.assertEqual(sync.compare_link(url, "a", "b"), url + "/-/compare/a...b")
        self.assertEqual(sync.git_url(sync.CLIENT), sync.CLIENT)

    def test_scratch_repos_preserve_bytes(self):
        url = "https://code.moenext.com/mycard/ygopro-database"
        with tempfile.TemporaryDirectory() as tmp, patch.object(sync, "net"):
            fx = sync.Fetcher(tmp)
            for path in (fx.repo(url), fx.files(url, "abc", ["/locales/zh-CN/cards.cdb"])):
                self.assertEqual(sync.run("git", "-C", path, "config", "--local", "remote.origin.url").strip(),
                                 url + ".git")
                self.assertEqual(sync.run("git", "-C", path, "config", "--local", "core.autocrlf").strip(), "false")
