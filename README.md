# My collection of dotfiles. (WIP)

## Setup

All steps are based on (mac)OS (X) with [Xcode](https://developer.apple.com/xcode/) with installed Commandline Tools and [Homebrew](http://brew.sh) installed

Additionally you need SDKMan:

    curl -s "https://get.sdkman.io" | bash

### Short way:

    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/cwr10010/dotfiles/master/install.sh)"

The same command updates an existing setup in `~/.dotfiles`, including one that
still uses oh-my-fish.

Alacritty has to be installed by hand from its
[releases](https://github.com/alacritty/alacritty/releases), Homebrew has
disabled the cask. macOS asks you to allow it on first start.

### What will be installed with several plugins and extensions:

- [Alacritty](https://github.com/alacritty/alacritty)
- [fish shell](https://fishshell.com)
- [tmux](https://github.com/tmux/tmux)
- [neovim](https://neovim.io)
- And the font:

  MesloLGS Nerd Font (https://www.nerdfonts.com/font-downloads)

### Optional / Final Things

Make Fish the standard shell:
echo (which fish) | sudo tee -a /etc/shells
chsh -s (which fish)

Initialize vale:
~/.local/share/nvim/mason/packages/vale/vale --config=$HOME/.config/vale/.vale.ini sync

Install the Java language server with a fixed version in Neovim:

    :MasonInstall jdtls@v1.63.0

The Mason registry points to a file that can't be downloaded for the current
version (as of December 2026). Don't update this package in `:Mason` until that
is fixed; then a normal update is enough.

Install the C# server used by easy-dotnet (needs the .NET SDK):

    dotnet tool install -g EasyDotnet

### AI chat in Neovim

sidekick.nvim runs Claude Code or the Copilot CLI inside Neovim. Each machine
uses one of them, install the one you need and log in inside the CLI:

    npm install -g @anthropic-ai/claude-code   # claude
    npm install -g @github/copilot             # copilot

`<leader>aa` toggles the chat, `<leader>af` sends the file, `<leader>av` the
selection. If both are installed, `claude` is used.

### Notes

`install.sh` does not install these, although parts of the configuration need them:

- .NET SDK (8 or newer), for easy-dotnet and C# projects:
  `brew install --cask dotnet-sdk`
- Java 21 or newer (via SDKMan), for `jdtls` and Java projects
- [Skim](https://skim-app.sourceforge.io), the PDF viewer used by vimtex
- A LaTeX distribution such as MacTeX
- Terraform, for the linter on `.tf` files: `brew install hashicorp/tap/terraform`
- The Flutter SDK, for Dart and Flutter projects. `flutter-tools` is only loaded
  if `flutter` is on the path: `brew install --cask flutter`

### LaTeX Letter Template

You can create a Scrlttr2 Letter with ease and a nice layout. These dotfiles provide Scrlttr2 .lco for that. Simply create a me.lco with your address data in the directory your .tex file of the letter will be, with the following content

    \newcommand{\myFirstname}{FIRSTNAME}
    \newcommand{\myFamilyname}{FAMILYNAME}
    \newcommand{\myStreet}{STREET AND NUMBER}
    \newcommand{\myTown}{TOWN}
    \newcommand{\myZipcode}{ZIPCODE}
    \newcommand{\myCell}{CELLPHONENUMBER}
    \newcommand{\myPhone}{PHONENUMBER}
    % \newcommand{\myFax}{}
    \newcommand{\myMail}{me@mail.com}
    % \newcommand{\myExtrainfo}{foobar}

    \LoadLetterOption{LetterEnclosure}

And then you can use that simply by creating your TeX file

    \documentclass[MyLetter]{scrlttr2}
    %---------------------------------------------------------------------------
    \begin{document}
    %---------------------------------------------------------------------------
    \LoadLetterOptions{KOMAold,me} % replace me with the name of your lco file
    %---------------------------------------------------------------------------
    \begin{letter}{Vorname Nachname\\
      Beispielstr. 1\\
    12345 Berlin\\
    Deutschland}
    %---------------------------------------------------------------------------
    % Further options
    \KOMAoptions{%%
    }
    %---------------------------------------------------------------------------
    \setkomavar{subject}{MEIN BETREFF}
    %---------------------------------------------------------------------------
    \opening{Sehr geehrte Damen und Herren,}

    TEXT5

    \closing{Mit freundlichen Grüßen}

    %---------------------------------------------------------------------------
    % \ps{PS:}

    %\encl{Lebenslauf\\Zeugnisse}
    % \cc{}
    %---------------------------------------------------------------------------
    \end{letter}
    %---------------------------------------------------------------------------
    \end{document}
    %---------------------------------------------------------------------------

and replace 'me' with the name of your .lco file (without the extention)
