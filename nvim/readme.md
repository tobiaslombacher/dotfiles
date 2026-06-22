---
title: readme.md
author: Tobias Lombacher
date: June 22, 2026
time: 11:14
tags: []
---

## Keymap Workflow Architecture

To prevent race conditions and keybinding crashes between local snippet templates, dictionary popups, and large-scale language model completions, keys are split into distinct, isolated layers:

| Keystroke | Targeted Plugin | Function |
| :--- | :--- | :--- |
| `<Tab>` | `nvim-cmp` / `luasnip` | Step downward through auto-complete choices or jump forward into active template spaces. |
| `<C-J>` | `luasnip` | Step backward through active template parameters. |
| `<C-a>` | `github/copilot.vim` | Instantly accept long-form gray ghost text predictions and snap them into the active buffer. |

### Mapping Troubleshooting Verification
If a shortcut combination ceases to function after a plugin update, run this query inside Neovim's control console to check which component is hijacking the listener thread:
```vim
:verbose imap <C-a>

