# Tealz

Tealz adds syntax highlighting, bracket matching, indentation, and a symbol outline for [Teal](https://github.com/teal-language/tl) (`.tl` and `.d.tl`) in Zed. The language server and formatter are optional and installed separately.

## Install from source

1. Get a local checkout of Tealz. Use Zed 1.33.0 (tested) or a compatible newer version.
2. Install Git and Rust via `rustup`. Zed uses Git to fetch the pinned grammar, Rust’s `wasm32-wasip2` target to build the extension, and `wasi-sdk` to build the grammar. Zed can fetch the target and SDK automatically; the initial build needs network access.
3. Run **`zed: install dev extension`** and select the directory containing `extension.toml`. After changing the extension, use **`zed: rebuild dev extension`**.
4. Open a `.tl` file and check that the status bar shows **Teal**. If the build fails, run **`zed: open log`**. If the Rust target is missing, run `rustup target add wasm32-wasip2` and try again.

## Language server

Install [teal-language-server](https://github.com/teal-language/teal-language-server) with `luarocks install teal-language-server` on Linux or macOS, or use the [Windows release](https://github.com/teal-language/teal-language-server/releases). If your LuaRocks installation defaults to Lua 5.5 and the server fails to start, try installing it with Lua 5.4 using `luarocks --lua-version=5.4 install teal-language-server`.

Add the installation’s `bin` directory to the `PATH` Zed sees for your worktree, then restart Zed. Tealz does not download or install the server. Syntax highlighting and editor queries do not need the server.

**Known limitation:** `teal-language-server` 0.3.0 does not decode percent-encoded file URIs. Use a project path without spaces or other characters that need URI escaping. The Tealz extension itself can stay where it is.

To test, copy `fixtures/editing.tl` into a space-free project folder and open that folder in Zed. Add `local wrong: integer = "text"`: you should see a type error that clears when you replace `"text"` with `1`. Try hovering over `advance`, jumping to its definition from the call, or requesting completions after `counter.`. Check **`zed: open log`** if the server does not start. Only open projects you trust: the server loads the project’s `tlconfig.lua` as Lua code when present.

If Zed reports that the server is missing, run `command -v teal-language-server` in the shell you use for the worktree. For a `luarocks --local` install, add `~/.luarocks/bin` to that shell’s `PATH` (`fish_add_path ~/.luarocks/bin` in Fish), then fully quit and reopen Zed. No language server is required for highlighting or the outline.

Server 0.3.0 can also shift hover highlights away from the symbol’s start or show placeholder hover text on punctuation. These are upstream hover limitations, not highlighting errors.

## Formatting with Cerulean

Install [Cerulean](https://github.com/efredriksson/cerulean). On Linux or macOS, the following installs the tested version for Lua 5.4:

```sh
luarocks --lua-version=5.4 --local install cerulean 1.9.2
```

Make sure Zed can find `ceru` on its `PATH`. For a local LuaRocks install with Fish, run `fish_add_path ~/.luarocks/bin`, then restart Zed if it was already open. Check the install with `ceru --version`.

Merge the following into your Zed `settings.json` or a project’s `.zed/settings.json`. This only affects **Teal** buffers and does not require rebuilding Tealz or running the language server.

```json
{
  "languages": {
    "Teal": {
      "formatter": {
        "external": {
          "command": "ceru",
          "arguments": ["--no-sort-requires", "-"]
        }
      }
    }
  }
}
```

Run **`editor: format`** on a Teal buffer. The `-` argument reads the current buffer from stdin and writes the formatted text to stdout, so unsaved edits are included. `--no-sort-requires` keeps the order of `require` calls. Add `"format_on_save": "on"` under `"Teal"` if you want automatic formatting on save.

Cerulean reports syntax errors on stderr and exits unsuccessfully; Zed rejects the result instead of replacing the buffer. If formatting fails, check **`zed: open log`**. To test the command outside Zed without modifying a fixture, run `ceru --no-sort-requires - < fixtures/highlighting.tl`.

## Documentation comments

Tealz highlights explicitly marked [Tealdoc](https://github.com/teal-language/tealdoc) comments: lines starting with `---` and long comments starting with `--[[--` (including forms such as `--[=[--`). Unmarked comments retain ordinary comment highlighting, even where Tealdoc might interpret an unmarked block as documentation from its position. Themes without a documentation-comment style use the normal comment style. This is syntax highlighting only; it does not run Tealdoc or add documentation to LSP hover.

## Limitations

- Teal LSP doesn't like paths with spaces in them.
- Teal LSP's hover is kinda borked. [Issue](https://github.com/teal-language/teal-language-server/issues/99)

## External software used

[Teal Language Server](https://github.com/teal-language/teal-language-server/)
[Tree Sitter Teal](https://github.com/euclidianAce/tree-sitter-teal)
[Cerulean](https://github.com/efredriksson/cerulean)
[Tealdoc](https://github.com/teal-language/tealdoc)

## AI Usage Disclosure

Most of this was generated by AI, because I needed an extension for something. I am not proud of it. As a result, I have given it an unlicense.

Models used:
- ChatGPT 6.2 Sol
- ChatGPT 6.3 Astra
