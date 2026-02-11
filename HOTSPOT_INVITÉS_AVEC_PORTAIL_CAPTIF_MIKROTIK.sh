
# HOTSPOT SUR VLAN 30 (INVITÉS)
############################################

# Interface hotspot
/ip hotspot profile
add name=HS-GUEST hotspot-address=192.168.30.1 dns-name=wifi.invite.local login-by=http-chap,http-pap

/ip hotspot
add name=HOTSPOT-GUEST interface=VLAN30-GUEST address-pool=POOL-GUEST profile=HS-GUEST


# UTILISATEURS HOTSPOT
############################################
/ip hotspot user
add name=invite1 password=invite123 profile=default
add name=invite2 password=invite123 profile=default


# PROFIL HOTSPOT (LIMITATION)
############################################
/ip hotspot user profile
set default session-timeout=2h idle-timeout=10m keepalive-timeout=5m \
shared-users=1 rate-limit=2M/2M


# PAGES PORTAIL (HTML PAR DÉFAUT)
############################################
/ip hotspot walled-garden
add dst-host=www.google.com
add dst-host=www.cloudflare.com


# FIREWALL HOTSPOT (INVITÉS)
############################################
/ip firewall filter
add chain=forward in-interface=VLAN30-GUEST out-interface=BR-LAN action=drop comment="BLOCK GUEST TO LAN"
add chain=forward in-interface=VLAN30-GUEST out-interface=ether1 action=accept comment="GUEST TO INTERNET"


# NAT HOTSPOT
############################################
/ip firewall nat
add chain=srcnat src-address=192.168.30.0/24 out-interface=ether1 action=masquerade comment="NAT GUEST HOTSPOT"


# REDIRECTION DNS POUR PORTAIL
############################################
/ip dns static
add name=wifi.invite.local address=192.168.30.1


# LOG HOTSPOT
############################################
/system logging
add topics=hotspot,info action=memory


# FIN HOTSPOT INVITÉS
############################################
