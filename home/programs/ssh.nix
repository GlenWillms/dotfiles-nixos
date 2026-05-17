{ isDarwin ? false, ... }:
let
  identityAgent = if isDarwin
    then "~/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"
    else "~/.1password/agent.sock";
in {
  home.file.".ssh/config".text = ''
    # 1. Bastion Host — accessible directly from anywhere
    Host serrano
      HostName serrano.peppr.ca
      User officeglen

    # 2. Individual Host Overrides
    Host bigip1
      HostName 192.168.5.245
      User root

    Host bigip2
      HostName 192.168.5.246
      User root

    Host ce
      HostName 192.168.7.165
      User admin

    Host blackcobra deck steamdeck
      HostName 192.168.6.30
      User deck

    Host poblano
      HostName 192.168.5.17
      IdentitiesOnly yes

    Host piripiri
      HostName piripiri.ff0000.pro

    Host fresno
      HostName 192.168.6.85

    Host control
      HostName 192.168.7.9

    Host worker1
      HostName 192.168.6.174

    Host worker2
      HostName 192.168.7.96

    Host californiawonder
      HostName californiawonder.ff0000.pro

    # 3. Dynamic ProxyJump for Homelab
    # Script exits 0 when NOT on home network → Match applies → ProxyJump serrano
    # Script exits 1 when on home network → Match skipped → direct connection
    Match host 192.168.4.*,192.168.5.*,192.168.6.*,192.168.7.*,bigip*,ce,blackcobra,deck,steamdeck,poblano,piripiri,fresno,control,worker*,californiawonder exec "~/.ssh/network_detect_home.sh"
      ProxyJump serrano
      ForwardAgent yes

    # 4. Global Defaults
    Host *
      User officeglen
      IdentityAgent "${identityAgent}"
      SetEnv TERM=xterm-256color
      LogLevel VERBOSE
      StrictHostKeyChecking ask
      Compression yes
      ServerAliveInterval 60
      ServerAliveCountMax 3
      ForwardAgent yes
  '';
}
