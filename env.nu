$env.PATH ++= [($env.HOME | path join '.npm-global/bin')]
$env.PATH ++= [($env.HOME | path join '.local/bin')]
$env.PATH = ($env.PATH | split row (char esep) | prepend $"($env.HOME)/.cargo/bin")

$env.config = {
  show_banner: false
  edit_mode: vi
}

let local_env = ($nu.default-config-dir | path join 'env.local.nu')
if ($local_env | path exists) { source $local_env }

# pnpm
$env.PNPM_HOME = "/Users/n0sfer/Library/pnpm"
$env.PATH = ($env.PATH | split row (char esep) | prepend $env.PNPM_HOME )
# pnpm end
