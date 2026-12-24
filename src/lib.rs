use zed_extension_api as zed;

struct Tealz;

impl zed::Extension for Tealz {
    fn new() -> Self {
        Self
    }

    fn language_server_command(
        &mut self,
        _language_server_id: &zed::LanguageServerId,
        worktree: &zed::Worktree,
    ) -> zed::Result<zed::Command> {
        let command = worktree.which("teal-language-server").ok_or_else(|| {
            "teal-language-server was not found on the worktree's PATH. Install it with \
             `luarocks install teal-language-server` (or download the Windows release), \
             add its bin directory to PATH, and restart Zed."
                .to_owned()
        })?;

        Ok(zed::Command {
            command,
            args: Vec::new(),
            env: worktree.shell_env(),
        })
    }
}

zed::register_extension!(Tealz);
