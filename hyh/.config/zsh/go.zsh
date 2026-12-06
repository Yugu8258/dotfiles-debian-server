# ~/.config/zsh/go.zsh
# Go environment (versions managed by goenv)

export GOENV_ROOT="$HOME/.goenv"
export PATH="$GOENV_ROOT/bin:$PATH"
eval "$(goenv init -)"

# Tool directory for the current Go version (gopls, etc.)
export PATH="$PATH:$(go env GOPATH)/bin"
