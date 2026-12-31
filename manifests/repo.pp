class syncthing::repo {
  if $::syncthing::manage_repo {
    case $facts['os']['family'] {
      'Debian': {
          ::apt::source { 'syncthing':
            location => 'http://apt.syncthing.net',
            release  => 'syncthing',
            repos    => 'stable-v2',
            include  => {
              'src' => false,
            },
            key      => {
              'name'   => 'syncthing-archive-keyring.gpg',
              'source' => 'https://syncthing.net/release-key.gpg',
            },
            before   => [
              Package[$::syncthing::package_name],
            ],
          }
      }
      default: {
          fail "Unsupported OS family: ${facts['os']['family']}"
      }
    }
  }
}
