
## create key
#ssh-keygen -t ed25519 -C "peixingzhou@sina.com" -f ~/.ssh/id_pubgithub_gh

# ¸öÈË GitHub
Host github.com
  HostName github.com
  User git
  IdentityFile ~/.ssh/id_pubgithub_gh
  IdentitiesOnly yes
