let
  koshchei = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINh45udLj81NiAX+8c9LsVL3wfTfIMjbCmgxXADVDgcS";
  mytabletHost = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIE2dg4nWLr5f0D6Hsqkv3bEfHTS1aBd33QWWZ41fFthZ";
in {
  "rclone-gdrive-token.age".publicKeys = [ koshchei ];
  "rclone-ydisk-token.age".publicKeys = [ koshchei ];
  "smbusiness-vpn.env.age".publicKeys = [ mytabletHost ];
  "smbusiness-samba-work.age".publicKeys = [ mytabletHost ];
}
