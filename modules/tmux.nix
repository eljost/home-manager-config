{
  pkgs,
  ...
}:
{
  programs.tmux = {
    enable = true;
    terminal = "tmux-256color";
    shortcut = "a";

    extraConfig = ''
      #unbind C-b
      #set -g prefix C-a
      #bind C-a send-prefix

      bind | split-window -h -c "#{pane_current_path}"
      bind - split-window -v -c "#{pane_current_path}"
      bind h previous-window
      bind l next-window

      set -g history-limit 102400
      set -g renumber-windows on

      bind c new-window -c "#{pane_current_path}" \; command-prompt -p "Name:" "rename-window '%%'"
      bind r source-file ~/.tmux.conf \; display-message "Reloaded config from .tmux.conf!"

      set -g mouse on
      set -as terminal-overrides ",xterm-256color:Tc"

      # Enable clipboard access in opencode
      set -g allow-passthrough on
      set -g set-clipboard on

      # When running opencode inside a bubblewrap sandbox it gets decoupled
      # from the terminal and it get its own terminal session. When a tmux
      # pane is resized the change is never propagated to opencode.
      # The hook below explicitly sends the SIGWINCH (window size changed)
      # signal to the opencode TUI.
      # Errors are suppressed via || true.
      set-hook -g window-layout-changed 'run-shell -b "pkill -WINCH -f \"bin/opencode( |$)\" || true"'
set-hook -g client-resized        'run-shell -b "pkill -WINCH -f \"bin/opencode( |$)\" || true"'

      set -g allow-passthrough on
      set -ga update-environment TERM
      set -ga update-environment TERM_PROGRAM
    '';
  };
}
