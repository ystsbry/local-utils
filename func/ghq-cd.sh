#!/bin/bash
ghq-cd() {
  local dir
  dir=$(ghq list -p | fzf) && cd "$dir"
}