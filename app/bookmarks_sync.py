#!/usr/bin/env python3
"""Bookmarks Sync App"""
import json
import os
import struct
import sys
import tempfile
from pathlib import Path
from typing import Any, Dict, List, TextIO


def read_message():
    """Read a single message"""
    raw_length = sys.stdin.buffer.read(4)
    if len(raw_length) != 4:
        return None
    (message_length,) = struct.unpack("@I", raw_length)
    return json.loads(sys.stdin.buffer.read(message_length))


MD_SPECIAL_CHARS = set(r"\`*_{}[]<>()#+-.!")


def escape_md(text: str) -> str:
    """Escape special characters in Markdown"""
    return "".join(f"\\{c}" if c in MD_SPECIAL_CHARS else c for c in text)


def write_md_1(fp: TextIO, nodes: List[Dict[str, Any]], indent: int = 0) -> None:
    """Write bookmark tree as Markdown to a file stream"""
    pad = "  " * indent
    for node in nodes:
        if node["type"] == "bookmark":
            fp.write(f"{pad}- [{escape_md(node['title'])}]({node['url']})\n")
        elif node["type"] == "folder":
            fp.write(f"{pad}- **{escape_md(node['title'])}**\n")
            write_md_1(fp, node["children"], indent + 1)


def write_md(bookmark_tree: Dict[str, Any]):
    """Write bookmark tree as Markdown"""
    with open(
        Path.home() / ".config" / "bookmarks_sync.mephi42.json", encoding="utf-8"
    ) as fp:
        target_path = json.load(fp)["output_file"]

    temp_fd, temp_path = tempfile.mkstemp(dir=os.path.dirname(target_path), text=True)
    try:
        with os.fdopen(temp_fd, "w", encoding="utf-8") as fp:
            write_md_1(fp, bookmark_tree)
        os.rename(temp_path, target_path)
    except:
        os.unlink(temp_path)
        raise


def main():
    """Entry point"""
    while True:
        message = read_message()
        if message is None:
            break
        write_md(message)


if __name__ == "__main__":
    main()
