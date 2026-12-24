# Tealz

Teal syntax and editing support for Zed. Install this directory with **`zed: install dev extension`** or run **`zed: rebuild dev extension`** if it is already installed. Building the dev extension requires Rust with the `wasm32-wasip2` target. Zed can install that target automatically when Rust is managed by `rustup`.

## Language server

Install [teal-language-server](https://github.com/teal-language/teal-language-server) with `luarocks install teal-language-server` on Linux or macOS, or use the [Windows release](https://github.com/teal-language/teal-language-server/releases). If your LuaRocks installation defaults to Lua 5.5 and the server fails to start, try installing it with Lua 5.4 using `luarocks --lua-version=5.4 install teal-language-server`.

Add the installation’s `bin` directory to the `PATH` Zed sees for your worktree, then restart Zed. Tealz does not download or install the server. Syntax highlighting and editor queries do not need the server.

**Known limitation:** `teal-language-server` 0.3.0 does not decode percent-encoded file URIs. Use a project path without spaces or other characters that need URI escaping. The Tealz extension itself can stay where it is.

To test, copy `fixtures/editing.tl` into a space-free project folder and open that folder in Zed. Add `local wrong: integer = "text"`: you should see a type error that clears when you replace `"text"` with `1`. Try hovering over `advance`, jumping to its definition from the call, or requesting completions after `counter.`. Check **`zed: open log`** if the server does not start. Only open projects you trust: the server loads the project’s `tlconfig.lua` as Lua code when present.
