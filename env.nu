$env.PATH ++= [($env.HOME | path join '.npm-global/bin')]
$env.PATH ++= [($env.HOME | path join '.local/bin')]
$env.PATH = ($env.PATH | split row (char esep) | prepend $"($env.HOME)/.cargo/bin")

$env.config = {
  show_banner: false
  edit_mode: vi
}

const local_env = (path self | path dirname | path join 'env.local.nu')
source $local_env

# pnpm
$env.PNPM_HOME = "/Users/n0sfer/Library/pnpm"
$env.PATH = ($env.PATH | split row (char esep) | prepend $env.PNPM_HOME )
# pnpm end
