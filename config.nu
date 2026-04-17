source './keybindings.nu'

print $"(ansi magenta)       _                        (ansi reset)"
print $"(ansi magenta)       \\`*-.                    (ansi reset)"
print $"(ansi magenta)        )  _`-.                 (ansi reset)"
print $"(ansi blue)       .  : `. .                (ansi reset)"
print $"(ansi blue)       : _   '  \\               (ansi reset)"
print $"(ansi blue)       ; *` _.   `*-._          (ansi reset)"
print $"(ansi blue)       `-.-'          `-.       (ansi reset)"
print $"(ansi magenta)         ;       `       `.     (ansi reset)"
print $"(ansi magenta)         :.       .        \\    (ansi reset)"
print $"(ansi magenta)         . \\  .   :   .-'   .   (ansi reset)"
print $"(ansi blue)         '  `+.;  ;  '      :   (ansi reset)"
print $"(ansi blue)         :  '  |    ;       ;-. (ansi reset)"
print $"(ansi blue)         ; '   : :`-:     _.`* ;(ansi reset)"
print $"(ansi yellow)[bug] (ansi magenta).*' /  .*' ; .*`- +'  `*' (ansi reset)"
print $"(ansi magenta)      `*-*   `*-*  `*-*'        (ansi reset)"

alias q = exit
alias c = clear
alias cl = claude
alias cld = claude --allow-dangerously-skip-permissions
alias dev = cd '~/_dev'
alias dcup = docker-compose up --build -d
alias dcstop = docker-compose down
alias dcomp = docker-compose
alias keepalive = caffeinate -i
alias emulator = ~/Library/Android/sdk/emulator/emulator -avd Pixel_8a
alias androidmcp = bash '/Users/n0sfer/_dev/android-mcp-server/start.sh'

alias chrome_dws = ^open -n -a "Google Chrome" --args --user-data-dir="~/.config/chrome-dev" --disable-web-security

# HTTP request helper with validation
def req [
  endpoint: string  # URL endpoint to post to
  body: record,  # Request body as a record (will be converted to JSON)
] {
  # Track validation errors
  mut body_valid = true
  mut endpoint_valid = true

  # Validate request body (must be a record)
  if not (($body | describe) | str contains "record") {
    $body_valid = false
  }

  # Validate endpoint (must be a valid URL)
  let url_regex = '^https?://[^\s/]+(/.*)?$'
  if not ($endpoint =~ $url_regex) {
    $endpoint_valid = false
  }

  # Throw appropriate errors based on what failed
  if not $endpoint_valid and not $body_valid {
    error make {
      msg: "Request body and endpoint are invalid"
      label: {
        text: "body must be a record, endpoint must be a valid URL",
        span: (metadata $body).span
      }
    }
  } else if not $endpoint_valid {
    error make {
      msg: "Endpoint is invalid"
      label: {
        text: "endpoint must be a valid URL (http:// or https://)",
        span: (metadata $endpoint).span
      }
    }
  } else if not $body_valid {
    error make {
      msg: "Request body is invalid"
      label: {
        text: "body must be a record",
        span: (metadata $body).span
      }
    }
  } else if not $endpoint_valid {
    error make {
      msg: "Endpoint is invalid"
      label: {
        text: "endpoint must be a valid URL (http:// or https://)",
        span: (metadata $endpoint).span
      }
    }
  }

  # All valid - make the request
  $body | to json | http post --allow-errors --full --content-type application/json $endpoint
}

def --env s [pattern:string] {
    let target = (ls | where type == dir | where name =~ $pattern | get name | first)
    if $target != null {
        cd $target
    } else {
        print $"Не найден каталог по шаблону ($pattern)"
    }
}

def hist [
    pattern?: string,
] {
    git hist
    | if $pattern != null {
        grep -i $pattern
    } else {
        $in
    } |
    less -RSXF
}

def gc [url?: string] {
    if ($url != null) {
        git clone $url
    } else {
        print $"Пример использования: gc https://github.com/owner/repo.git"
    }
}

source "./scripts/themes/nu-themes/catppuccin-mocha.nu"
source ".zoxide.nu"


# Exa API Key
$env.EXA_API_KEY = "4c7fef25-bdda-4832-85c7-b887a143849f"
