let
  mytablet = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINh45udLj81NiAX+8c9LsVL3wfTfIMjbCmgxXADVDgcS";
  mytabletHost = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIE2dg4nWLr5f0D6Hsqkv3bEfHTS1aBd33QWWZ41fFthZ";
in {
  "rclone-gdrive-token.age".publicKeys = [ mytablet ];
  "rclone-ydisk-token.age".publicKeys = [ mytablet ];
  "smbusiness-vpn.env.age".publicKeys = [ mytabletHost ];
}
